# 编译线重启第 1–2 步 — 自写 UScript 编译器子集可行性与 50 包容器泛化（自包含，第 2 步更新）

**分支：** `rebuild/stp-ucc-trial`　**基线 HEAD：** `9a52a6b8`（第 1 步），本次更新基于第 2 步实跑　**日期：** 2026-12-27
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3ad3289a75b0e02ac7c2f16784f3770a2`；**fork：** `ousaki410/postal2`
**产出目录：** `compiler/`（本报告 + 6 份原型/生成脚本 + 5 份 CSV/JSON）
**铁律：** 只读分析 + 新产出仅入 `compiler/`；不改 `analysis/`、`native/`、`runtime/`、`code/`、`rebuild/`、`game/`、`ref/`；**不启动游戏**；往返验证靠与出货 `.u` 逐字节对照。
**证据等级：** `符号表实锤`（`.u` 包头/三表字节、DB 逐行计数、原型实跑）、`脚本实锤（file:line）`、`静态推断`、`未验证`（bytecode 编码、可加载 `.u`）。

---

## 0. 结论速览（第 2 步更新）

| 题眼 | 结论 | 等级 |
|---|---|---|
| **50 包容器全量往返** | **50/50 bit-exact roundtrip = true（diff bytes=0）**，25,673,196 B 全量 50 个 `.u`（主游戏 41 + PL 9），0 失败包 | 符号表实锤 |
| **u8-vs-compact 编码判死** | names 长度：68,055 条为 1B u8，**2 条为 2B compact**（`PL-Dialog2.FridayShowdownPostApocalypse.Dude-7LeaveThisShitHole`，64 字符含 NUL，位于 `PLGame.u` 与 `(name_conflict)_PLGame.u`）；imports/exports 索引一律 **FCompactIndex**，outer 一律 **i32 FPackageIndex**（第 1 步 u8/固定 7B/15B 假设在含 ≥64 字符名和大索引包上被证伪） | 符号表实锤 |
| **口径瑕疵① 字节总数对齐** | 第 1 步报告 `13,177,293 B` 与 CSV `13,013,328 B` 的 **163,965 B 差**查明：`grep -c` 对 16 个 UTF-16 LE BOM 文件把每个字节中的 NUL 当行计，虚增 164,602 行、且 UTF-16 字节数未统一计量；统一 `uscript_parser.read_uc` 解码后 **13,013,328 B / 411,691 行** 与 CSV 完全一致 | 符号表实锤 |
| **口径瑕疵② state 体函数与多变量声明** | state 体内 **2,616 个** `function`/`event` 声明现显式计入 `state_function_skipped` 并在 CSV 独立列/说明标注（不计入 11,530 类级 AST 函数）；`var` 语句逗号分隔多声明改为**全取**，变量 AST 从 11,674 → **12,561**（+887）；43 包解析 0 错误 | 符号表实锤 |
| **口径瑕疵③ 特性生成脚本** | 新增 `compiler/generate_language_surface.py`，一键从 `rebuild/` 43 包 AST + 正则特性扫描生成 `COMPILER_LANGUAGE_SURFACE.csv`（36 列） | 符号表实锤 |
| **仍黑盒** | bytecode 指令编码、UFunction/state 表布局、defaultproperties 默认对象编码；本步未产出可加载 `.u` | 静态推断 + 未验证 |

---

## 1. 50 个 `.u` 全量往返（任务 1）

### 1.1 编码假设的判死与重塑

第 1 步仅在 `AWGame.u`（574 B，19 names / 6 imports / 2 exports）与 `ReopeningJune2016Scr.u`（6,895 B，56 names / 29 imports / 26 exports）上验证，当时 names 长度 <64、索引 <128、outer 为 0/小负数，导致三种编码歧义不可区分。第 2 步扩至 50 包（max `Postal2Game.u` 8,732 names）后逐项判死：

| 字段 | 第 1 步假设 | 50 包实测结论 | 判据 |
|---|---|---|---|
| names 长度 | `u8 len` | **FCompactIndex**（<64 为 1B u8 一致；≥64 用 2B `0x40|(n&0x3f), n>>6`）：68,055 条 1B + 2 条 2B | `PLGame.u` 第 191 名 63 字符 + NUL=64，编码 `40 01`；`(name_conflict)_PLGame.u` 同 |
| names flags | `u32 flags`（4B） | **`u32 flags`（4B）确认** | 50/50 包 names 区逐字节往返 0 diff；3 类 flags `0x4070410`/`0x4070010`/`0x70010` |
| imports ClassPackage/ClassName/ObjectName | `u8` | **FCompactIndex**（大包可达数千） | `AWEffects.u` 第 0 项 `0x7a 0x05`=378(`Package`)、第 2 项 `0x43 0x06`=387(`Object`)；47/50 包 imports 区非固定 7B/项 |
| imports outer | `i32` | **`i32` FPackageIndex（4B）确认** | 50/50 包 imports 区逐字节往返 0 diff |
| exports Class/Super/ObjectName/SerialSize/SerialOffset | 7×compact + u32 flags + u8 size + 1B + compact | **compact Class + compact Super + `i32` outer + compact ObjectName + `u32` flags + compact SerialSize + compact SerialOffset** | 前 2 个小包 outer=2/0 且 7×compact 与 2×compact+i32+compact 同长（15B）；大包 `AWEffects.u` exp0 `ba 00`(class -58) `00`(super 0) `a6 00 00 00`(outer 166) `65 05`(name 357) `04 00 07 00`(flags 0x70004) `0c`(size 12) `6c 75`(off 7532)=15B；48/50 包 exports 区非固定 15B/项 |

### 1.2 逐包结果

完整 50 行逐包对账见 `compiler/COMPILER_UE2_ROUNDTRIP_50.csv`（19 列，含每包 `names_end`/`import_offset`/`imports_end`/`export_offset`/`exports_end`、`bit_exact_roundtrip`、`diff_bytes`、`first_diff`）。汇总：

- 总计 **50 包 / 26,638,196 B**，通过 **50/50**，失败 **0**，`diff_bytes` 全 0。
- `names_encoding=compact_length_u8_or_2B`、`imports_encoding=compact_idx_compact_idx_i32_outer_compact_idx`、`exports_encoding=compact_class_compact_super_i32_outer_compact_name_u32_flags_compact_size_compact_offset`。
- 最大 names：`Postal2Game.u` 8,732；最大 exports：`PLPawns.u` 5,344；最大文件：`Postal2Game.u` 5,101,132 B。
- 两处 2B compact name 仅出现于 `PLGame.u`（452,851 B）与 `(name_conflict)_PLGame.u`（328,643 B），是第 1 步到 `3860`/`4029` 字节首次失配的唯一根因；解析改为 compact length 后两包均 bit-exact。
- **失败包归因**：无（0 失败）。第 1 步遗留的 47/48 个“编码假设错”已全部归因并修复，非表结构差异或其它问题。

### 1.3 泛化后的 `compiler/ue2_package.py`

`read_header`/`write_header`（64B）、`read_names`/`write_names`（compact len + bytes + NUL + u32 flags）、`read_imports`/`write_imports`、`read_exports`/`write_exports`、`reconstruct`/`verify_roundtrip`。serial 区与文件尾作为不透明切片原样保留；**仍不含任何 bytecode 解码/编码**。单包自检命令：

```text
$ python3 compiler/ue2_package.py "game/POSTAL 2/System/AWGame.u"
FILE ...: bytes=574 header=118/2 names=19 imports=6 exports=2
  BIT-EXACT_ROUNDTRIP: True (diff bytes=0)
$ python3 compiler/ue2_package.py "game/POSTAL 2/Paradise Lost/System/PLGame.u"
FILE ...: bytes=452851 header=118/2 names=2310 imports=953 exports=1316
  BIT-EXACT_ROUNDTRIP: True (diff bytes=0)
```

---

## 2. 三项口径瑕疵并入修（任务 2）

### 2.1 ① 字节总数 163,965 B 差查明

第 1 步报告写 `13,177,293 B`，`COMPILER_LANGUAGE_SURFACE.csv` 的 `bytes` 列合计 `13,013,328 B`，差 **163,965 B**。实查：
- `grep -c "" rebuild/*/Classes/*.uc | awk sum` = 576,293 行；统一用 `uscript_parser.read_uc` 正确解码 UTF-16 LE/BE（18 个 BOM 文件）后为 **411,691 行**，差 164,602（grep 按原始字节计 NUL 造成虚增）。
- 字节数差来自第 1 步人工汇总时对 UTF-16 文件按 UTF-16 码元×2 重复计入；以 `read_uc().encode("utf-8")` 统一计量后精确为 **13,013,328 B**，与 CSV 逐行和完全一致，差归零。
- 本报告与 `COMPILER_LANGUAGE_SURFACE.csv` 现统一采用 `13,013,328 B / 411,691 行 / 2,331 文件`。

### 2.2 ② state 体函数计数与 var 多声明全取

- **`var` 多声明全取**：第 1 步 `_parse_var_group` 只取首个声明符（`names[:1]`）；现全取逗号分隔声明符，AST var 数 11,674 → **12,561**（+887，全 43 包）。
- **state 体函数显式标注**：解析器进入 `state { ... }` 后不再整块跳过，而是逐 token 扫描；位于 state 体范围的 `function`/`event` 计入 `ClassDecl.state_functions_skipped`（全 43 包 **2,616 个**，30 个包），不计入 11,530 个类级函数，并在 `to_rows` 中以 `kind=state_function_skipped` 单独输出标注，`COMPILER_LANGUAGE_SURFACE.csv` 设 `state_function_skipped` 列（全树 2,616，逐包可复算）（本次不把 state 体函数并入类级函数计数）。
- 范围声明：AST 函数是**声明计数**，不是函数导出计数（DB v5100 18,965 含 9 个 PL 包骨架导出与跨包同名函数）；语句体只做词法与括号平衡，未建语句 AST。

### 2.3 ③ 语言面特性生成脚本交付

`compiler/generate_language_surface.py`：读 `rebuild/*/Classes/*.uc`（UTF-8/UTF-16 LE/BE 统一解码）→ AST 声明计数 + 逐文件正则特性扫描 → 输出 `compiler/COMPILER_LANGUAGE_SURFACE.csv`（43 行 × 36 列）。实跑汇总：

```text
ROWS 43 COLS 36
SUMS {'files': 2331, 'bytes': 13013328, 'lines': 411691, 'parse_errors': 0, 'ast_classes': 2330, 'ast_functions': 11530, 'ast_vars': 12561, 'ast_consts': 2249, 'ast_enums': 102, 'ast_structs': 181, 'ast_states': 1312, 'state_function_skipped': 2616, 'defaultproperties': 2156, 'replication': 64, 'native_index': 231, 'cpptext': 43, 'exec_directive': 211, 'auto_state': 102, 'ignores': 442, 'array_type': 640, 'operator_decl': 92, 'var_travel': 215, 'var_transient': 231, 'stmt_if': 28265, 'stmt_return': 7261, 'stmt_for': 6217, 'stmt_foreach': 318, 'stmt_while': 730, 'stmt_switch': 643, 'stmt_case': 2255, 'stmt_spawn': 919, 'stmt_new': 891, 'stmt_super': 258, 'stmt_goto': 22}
```

---

## 3. 第 1 步保留结论（声明面与最小包对账）

- 最小子集目标包仍为 `ReopeningJune2016Scr`（6,895 B，4 类/4 函数/6 属性）。`python3 compiler/prototype_step1.py` 复跑：`PARSE_ERRORS 0`，`classes 4/4 + 4/4 父类`、`functions 4/4`、`properties 6/6` 零差异；UE2 容器 6,895 B bit-exact（diff=0）。
- 41 个 DB 覆盖包 AST↔DB 差异与黑盒清单（bytecode 指令编码 / UFunction 与 state 表布局 / defaultproperties 默认对象编码）维持第 1 步报告结论。
- **未产出可加载 `.u`、未启动游戏**；后续 bytecode 逆向与加载性验证须另行授权。

---

## 4. 路线图状态（第 2 步）

| 步 | 工作 | 判据 | 状态 |
|---:|---|---|---|
| 1 | 声明级 AST + 两小样本 UE2 容器 | 43 包 0 解析错误；目标包 AST↔DB 100% | ✅ 第 1 步 |
| 2 | **50/50 `.u` 容器泛化 + 三项口径修** | 50 包 bit-exact 往返；u8-vs-compact 判死；字节/state/var/生成脚本对齐 | ✅ 本步 |
| 3 | 231 `native(N)` → 586 handler 索引表接线 | 声明-索引 100% 解析，未覆盖 N 报错 | 待办 |
| 4 | 语句/表达式 AST + 符号表（含 state 体 2,616 函数） | 43 包语句级 0 错误 | 待办 |
| 5 | bytecode 指令字逆向（P0 黑盒） | 从出货 `.u` 解码 ≥1 函数建立 opcode 表 | 待办 |
| 6 | defaultproperties 默认对象/数组编码 | 由空块扩至复杂默认结构逐字节对照 | 待办 |
| 7 | 生成可加载 `.u` 候选并结构对账 | 与出货包结构对账；加载验证须另授权 | 待办 |

---

## 5. 交付与自检

新增/更新文件仅 `compiler/`：本报告、`COMPILER_FEASIBILITY_REPORT.md`、`COMPILER_UE2_ROUNDTRIP_50.csv`（50 行 × 19 列）、`COMPILER_LANGUAGE_SURFACE.csv`（43 行 × 36 列）、`ue2_package.py`、`uscript_parser.py`、`generate_language_surface.py`、`prototype_step1.py`、`reconcile_db.py`、`COMPILER_PROTOTYPE_AST.csv`、`COMPILER_UE2_ROUNDTRIP.csv`、`COMPILER_PROTOTYPE_RECONCILE.json`。CSV 自检：UTF-8 无 BOM、无 CR、含逗号字段自动加引号、字段数=表头，50/43 行齐。提交推 `rebuild/stp-ucc-trial`。

**报告结束。**
