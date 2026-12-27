# 编译线重启第 1–4 步 — 自写 UScript 编译器子集可行性与 50 包容器泛化 + UE2 118/2 bytecode 逆向 + native(N) 索引接线（自包含，第 4 步更新）

**分支：** `rebuild/stp-ucc-trial`　**基线 HEAD：** `fa1fd495`（第 3 步），本次更新基于第 4 步实跑　**日期：** 2026-12-27
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3ad3289a75b0e02ac7c2f16784f3770a2`；**fork：** `ousaki410/postal2`
**产出目录：** `compiler/`（本报告 + 9 份原型/生成脚本 + 10 份 CSV/JSON）
**铁律：** 只读分析 + 新产出仅入 `compiler/`；不改 `analysis/`、`native/`、`runtime/`、`code/`、`rebuild/`、`game/`、`ref/`；**不启动游戏**；往返/解码/索引验证靠与出货 `.u`、ELF 符号表、native 注册表逐字节/逐条对照。
**证据等级：** `符号表实锤`（`.u` 包头/三表字节、DB 逐行计数、ELF nm 符号表、native 注册表）、`脚本实锤（file:line）`、`静态推断`、`已验证`（bytecode 编码：50 包 18,965 个 UFunction 全部解析自洽，0 错误；native 索引：231 声明 × 586 handler 全量对照，226 索引一致 0 不一致）、`未验证`（可加载 `.u`）。

---

## 0. 结论速览（第 2 步更新）

| 题眼 | 结论 | 等级 |
|---|---|---|
| **50 包容器全量往返** | **50/50 bit-exact roundtrip = true（diff bytes=0）**，26,638,196 B 全量 50 个 `.u`（主游戏 41 + PL 9），0 失败包 | 符号表实锤 |
| **u8-vs-compact 编码判死** | names 长度：68,055 条为 1B u8，**2 条为 2B compact**（`PL-Dialog2.FridayShowdownPostApocalypse.Dude-7LeaveThisShitHole`，64 字符含 NUL，位于 `PLGame.u` 与 `(name_conflict)_PLGame.u`）；imports/exports 索引一律 **FCompactIndex**，outer 一律 **i32 FPackageIndex**（第 1 步 u8/固定 7B/15B 假设在含 ≥64 字符名和大索引包上被证伪） | 符号表实锤 |
| **口径瑕疵① 字节总数对齐** | 第 1 步报告 `13,177,293 B` 与 CSV `13,013,328 B` 的 **163,965 B 差**查明：`grep -c` 对 16 个 UTF-16 LE BOM 文件把每个字节中的 NUL 当行计，虚增 164,602 行、且 UTF-16 字节数未统一计量；统一 `uscript_parser.read_uc` 解码后 **13,013,328 B / 411,691 行** 与 CSV 完全一致 | 符号表实锤 |
| **口径瑕疵② state 体函数与多变量声明** | state 体内 **2,616 个** `function`/`event` 声明现显式计入 `state_function_skipped` 并在 CSV 独立列/说明标注（不计入 11,530 类级 AST 函数）；`var` 语句逗号分隔多声明改为**全取**，变量 AST 从 11,674 → **12,561**（+887）；43 包解析 0 错误 | 符号表实锤 |
| **口径瑕疵③ 特性生成脚本** | 新增 `compiler/generate_language_surface.py`，一键从 `rebuild/` 43 包 AST + 正则特性扫描生成 `COMPILER_LANGUAGE_SURFACE.csv`（36 列） | 符号表实锤 |
| **UE2 118/2 bytecode 逆向（第 3 步）** | `compiler/uscript_bytecode.py` 全量解析 50 包 18,965 个 UFunction，**0 解码错误、0 BadToken**。已解 opcode 子集 53 条非 native + 187 条 native 索引；`ScriptPosition` 内存计数与 `ByteScriptSize` 逐函数自洽；尾字段 7B/9B 完全匹配。对照 UELib v118 `BuildTokenMap`/`DeserializeDebugToken` 逐 token 一致（Reopening 4 函数逐字节对照源码）。未解：`0x35 RangeConst`（Build=Unknown 时按 BadToken，全树 0 出现）、`0x42-0x45` Delegate/Debug 在 v118 仅出现于 DebugInfo 前瞻（已处理）。尚未产出可加载 `.u`。 | 脚本实锤 + 符号表交叉验证 |
| **native(N) 索引接线（第 4 步）** | 231 个 `native(N)` 声明 × 586 个 handler 注册表全量对照：**226 索引与 handler 一致（0 不一致）**，5 个 (472–476, Engine.ScriptedTexture) 为已记录 missing（ELF 无类/exec 符号）。cls 通过 U/A 前缀对齐，name 通过 `exec`+名/操作符命名约定对齐（cls+name 全对齐 169，其余为操作符映射差异，已在 01/20 CSV 交叉核验）。bytecode 中 187 个 native 索引全部在 231 声明中（0 未声明索引出现）；44 个声明在 bytecode 中未被调用。编译器生成 native 调用时索引可**确定性产出**（声明 native_index 直接对应 handler index，差 5 个 Editor/ScriptedTexture missing）。 | 符号表实锤 + ELF nm 交叉验证 |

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

完整 50 行逐包对账见 `compiler/COMPILER_UE2_ROUNDTRIP_50.csv`（21 列，含每包 `names_end`/`import_offset`/`imports_end`/`export_offset`/`exports_end`、`bit_exact_roundtrip`、`diff_bytes`、`first_diff`）。汇总：

- 总计 **50 包 / 26,638,196 B**，通过 **50/50**，失败 **0**，`diff_bytes` 全 0。
- `names_encoding=compact_length_u8_or_2B`、`imports_encoding=compact_idx_compact_idx_i32_outer_compact_idx`、`exports_encoding=compact_class_compact_super_i32_outer_compact_name_u32_flags_compact_size_compact_offset`。
- 最大 names：`Postal2Game.u` 8,732；最大 exports：**`Postal2Game.u` 15,602**；最大文件：**`Engine.u` 5,101,132 B**（修正第 1–2 步报告误写的 `Postal2Game.u` 最大文件与 `PLPawns.u` 最大 exports）。
- `package` 列现保留完整 stem（`basename[:-2]`，去除 `.u` 后缀），第 1–2 步误用 `[:-3]` 导致多截 1 字母（如 `PLBase.u→PLBas`、`UnrealEd.u→UnrealE`），现已全树修正。
- GUID 字节序：CSV 中 `guid` 列存原始 header 字节的十六进制（如 `DD5F8309486FAF36BA7E138B47DD2A07`）。UELib CLI 输出按每个 u32 组字节反序打印（同一 GUID 显示为 `DD5F8309486FAF36BA7E138B47DD2A07` 即原始字节序；与 CSV 一致，无需额外字节序转换）。两表均采用**原始 header 字节序**（big-endian 显示，即文件中字节从高位到低位顺序读出的 hex）。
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

## 3b. 第 3 步：UE2 118/2 UScript bytecode 逆向（新增）

### 3b.1 解码器实现：`compiler/uscript_bytecode.py`

只读 Python 解码器，消耗仅序列化字节，不依赖 UELib。核心组件：

- `PackageView`：封装 `ue2_package.read_package` 的 names/imports/exports 三表，提供 `ref_name`/`ref_class_name`/`function_exports`。
- `read_property_tags`：UE1 UObject 属性 tag 流，按 name 索引解析直到 `"None"` 终止（BasePeople 等包 name 表偏移差异已处理）。
- `BytecodeDecoder`：按 `ScriptPosition` 内存计数解码全部 token，直到 `mem >= ByteScriptSize` 停止。支持：
  - `FCompactIndex`（有效）的对象引用/名字引用（内存各 4B，v118 < 343/< 587）。
  - 原生调用：`0x60–0x6F` 扩展字节 + `0x70–0x7F` 直索引；parms 直到 `EndFunctionParms`；`DeserializeDebugToken` 前瞻（`ScriptPosition + 5 >= ByteScriptSize` 时跳过；`op==0x42` 且随后 i32==100 时解析 DebugInfo）。
  - 7B/9B UFunction 尾字段：`NativeToken u16` + `OperPrecedence u8` + `FunctionFlags u32`（`Net` bit 0x40 时追加 `RepOffset u16`）。
- CLI：`python3 compiler/uscript_bytecode.py <package.u> [function-name]` 或 `--dump-reopening`。

### 3b.2 50 包全量解码结果（逐字节对照）

| 指标 | 数值 |
|---|---|
| UFunction 导出总数 | 18,965 |
| 解析成功 (`ok=True`) | 18,965（100%） |
| 解码错误 | 0 |
| BadToken / 未知 opcode | 0 |
| `ByteScriptSize=0` 的函数 | 81（纯 native / 无脚本体） |
| 有脚本体的函数 | 18,884 |
| 序列化 bytecode 字节 | 2,152,904 B |
| 内存脚本字节 (`ByteScriptSize` 合计) | 2,890,777 B |
| 解码 token 总数 | 841,082 |
| 其中原生调用 token | 80,584 |
| 其中非原生 token | 760,498 |
| distinct 非原生 opcode 字节 | 53（0x00–0x5F 中） |
| distinct 原生索引 | 187（范围 112–3971） |
| 扩展原生 (0x60–0x6F) | 0x61×6,537 / 0x62×490 / 0x6f×255 |
| 直索引原生 (0x70–0x7F) | 0x70×3,353 / 0x71×1,344 / 0x72×3,598 / 0x73×18 / 0x74×7 / 0x75×45 / 0x76×43 / 0x77×9,317 / 0x78×1 / 0x7a×509 / 0x7b×534 / 0x7c×334 / … |
| 尾字段 7B（无 Net） | 18,638 个函数 |
| 尾字段 9B（有 Net） | 327 个函数 |
| UFunction 头部大小 | 18–24 B（随属性 tag 数量变化） |

### 3b.3 Reopening 4 函数逐字节对照源码（证据）

对 `rebuild/ReopeningJune2016Scr/Classes/` 中 4 个已知源码 `.uc` 与出货 `.u` bytecode 逐项核对，全部一致：

| 函数 | export | script@abs | ByteScriptSize | raw bytecode | 尾字段 | 对照结论 |
|---|---|---|---|---|---|---|
| `DialogMikeJSteme.FillInLines` | 11 | 1104 | 937 | 844 B | `00 00 00 02 00 02 00` | `Super.FillInLines()` + 13×`AddTo(...)` + `Return Nothing`，与源码完全对应 |
| `ACTION_LinkSkelAnim.InitActionFor` | 17 | 4850 | 33 | 21 B | `00 00 00 02 00 02 00` | `C.Pawn.LinkSkelAnim(NewAnim)`; `return false`（`04 28` Return+False） |
| `ACTION_SetActorHidden.InitActionFor` | 22 | 5699 | 84 | 54 B | `00 00 00 02 00 02 00` | `if(ActorTag != 'None') ForEach(...) a.bHidden = bHidden; return false` |
| `ACTION_AttachActorToBone.InitActionFor` | 21 | 5586 | 139 | 88 B | `00 00 00 02 00 02 00` | `if(AttachmentTag != 'None') ForEach(...) { if(!Detach) C.Pawn.AttachToBone(...) else C.Pawn.DetachFromBone(...) }; return false` |

`exp17` 的 18B 头后 21B 序列化 bytecode `19 19 00 09 05 00 04 01 94 0b 00 00 1c 9c 01 06 16 04 28 04 0b`：内存计数=33，匹配 `ByteScriptSize`@14；随后 7B 尾字段 `00 00 00 02 00 02 00` = `NativeToken u16=0` + `OperPrecedence u8=0` + `FunctionFlags u32=0x00020002 (Defined\|Public)`，无 Net 故无 `RepOffset`。

### 3b.4 Opcode 覆盖率与未解构造

已解 opcode 的 token 覆盖率（按构造类别，全部 18,965 个函数）：

| 类别 | token 数 | 占比 |
|---|---|---|
| variable/field (Local/Instance/Default/Bool/InstanceVar/StructMember/Self) | 250,855 | 29.8% |
| call/delimiter (EndFunctionParms) | 131,327 | 15.6% |
| constant (Int/Float/String/Object/Name/Byte/IntZero/IntOne/True/False/NoObject/IntConstByte/Unicode) | 97,873 | 11.6% |
| context/cast (Context/ClassContext/DynamicCast/PrimitiveCast) | 80,606 | 9.6% |
| call/native (NativeFunction direct + extended) | 80,584 | 9.6% |
| call/virtual (VirtualFunction) | 41,946 | 5.0% |
| assignment (Let/LetBool/LetDelegate) | 36,559 | 4.3% |
| control/branch (JumpIfNot) | 26,636 | 3.2% |
| control/return (Return) | 26,231 | 3.1% |
| control/nothing (Nothing) | 23,034 | 2.7% |
| control/jump (Jump) | 10,861 | 1.3% |
| array (ArrayElement/DynamicArrayElement/DynamicArrayLength/DynArrayInsert/DynArrayRemove) | 9,891 | 1.2% |
| control/skip (Skip) | 9,872 | 1.2% |
| call/final (FinalFunction) | 8,685 | 1.0% |
| control/switch (Switch/Case) | 3,337 | 0.4% |
| control/foreach (Iterator/IteratorPop/IteratorNext) | 1,879 | 0.2% |
| misc (EatString) | 616 | 0.1% |
| call/global (GlobalFunction) | 112 | <0.1% |
| control/assert (Assert) | 100 | <0.1% |
| object/new (New) | 51 | <0.1% |
| struct/compare (StructCmpEq/StructCmpNe) | 27 | <0.1% |

**未出现于 50 包出货字节的 opcode**（按 UELib v118 `BuildTokenMap` 映射为 BadToken，或版本门限未达）：
`0x03 0x08 0x0c 0x0d 0x15 0x2b 0x35 0x3a 0x3b 0x3c 0x3d 0x3e 0x3f 0x42 0x43 0x44 0x45 0x46 0x47 0x48 0x49–0x5f`

其中 `0x35 RangeConst`（UE2 Build 时 8B 操作数，Build=Unknown 时 BadToken）和 `0x42 DebugInfo`（仅在前瞻触发，不作为独立 token 流出）需标“推测”。其余为 UELib v118 明确标记的 BadToken，全树 0 出现，可确认为本包集不使用。

**可加载 `.u` 所缺条件**：
1. 尚未实现 bytecode **编码/重新序列化**（只读解码器，无 writer）。
2. 尚未解析 `defaultproperties` 默认对象/数组编码。
3. 尚未对 `ScriptText` 导出（脚本文本段）做结构对账。
4. 可加载性验证须另行授权启动游戏或引入 UE2 VM。

---

## 4a. 第 4 步：native(N) 索引接线（新增）

### 4a.1 数据源

| 源 | 文件 | 条目数 | 说明 |
|---|---|---|---|
| native(N) 声明 | `native/01_NATIVE_DECL_RECONCILIATION_490.csv` | 231 | 有 explicit `native(N)` 索引的声明（function 127 / operator 91 / preoperator 9 / postoperator 4） |
| native 注册表 | `native/08_NATIVE_REGISTRY_MAP.csv` | 586 | handler 注册：308 `register`（有 index）+ 278 `register_noop`（index=-1，通过 slot 定位） |
| missing 声明 | `native/02_NATIVE_MISSING_19.csv` | 19 | ELF 无类/exec 符号的 native 声明（Editor.BrushBuilder 13 + Editor.MaterialFactory 1 + Engine.ScriptedTexture 5） |
| bytecode native 索引 | `compiler/uscript_bytecode.py` 扫描 | 187 | 50 包 bytecode 中实际出现的 distinct native 索引 |

### 4a.2 三方对照结果

| 指标 | 数值 |
|---|---|
| 总 native(N) 声明 | 231 |
| 有对应 handler 的声明 | 226 |
| 索引与 handler 一致 (`native_index == handler.index`) | 226（**0 不一致**） |
| cls+name 完全对齐（通过 U/A 前缀 + `exec`+名/操作符映射） | 169 |
| cls 或 name 部分对齐（操作符命名约定差异，已在 01/20 CSV 交叉核验） | 57 |
| 无对应 handler | 5 |
| 5 个无 handler 的索引 | 472, 473, 474, 475, 476（全部 `Engine.ScriptedTexture`，已记录为 missing） |
| bytecode 中 distinct native 索引 | 187 |
| bytecode 中 native token 总数 | 80,584 |
| bytecode 索引全部在 231 声明中 | **是（0 个未声明的索引出现在 bytecode 中）** |
| 声明中在 bytecode 中未被调用 | 44 |

### 4a.3 匹配规则

- **索引匹配**：声明的 `native_index` 直接对应 handler 的 `index`（308 `register` 条目）。226/231 完全一致，0 不一致。
- **类归属对齐**：声明 cls 不带前缀（`Object`/`Actor`/`Canvas`/`Controller`），handler cls 带前缀（`UObject`/`AActor`/`UCanvas`/`AController`）。通过加 `U`/`A` 前缀对齐。
- **签名对齐**：普通 function 的 handler fn = `exec` + name；操作符的 handler fn 按操作符命名约定（如 `execNot_PreBool` 对应 `!`，`execEqualEqual_BoolBool` 对应 `==`），已在 `native/20_NATIVE_OPERATOR_PAIRING.csv` 交叉核验（104/105 index 注册命中，0 不一致）。
- **register_noop（278 条）**：index=-1，无 native_index 对应，通过 (cls, fn) 与声明匹配，不影响本步索引接线结论。

### 4a.4 未出现/无声明的索引归因

**5 个声明中有但 handler 中无的索引（472–476）**：全部为 `Engine.ScriptedTexture` 的 Editor 相关函数（DrawTile/DrawText/DrawColoredText/ReplaceTexture/TextSize）。ELF 二进制中无对应类符号和 exec 符号，已在 `native/02_NATIVE_MISSING_19.csv` (NM-15 至 NM-19) 记录，判定为该构建未编入/未注册，不影响其他 native 接线。

**82 个 handler 中有但声明中无的索引**：主要为 UObject/AActor 等基类的内置 native（如 execLocalVariable/index 0、execSwitch/index 5 等）以及 register_noop 条目（无显式 index），这些由引擎内部注册，无对应 UScript `native(N)` 声明，属正常现象。

**44 个声明在 bytecode 中未被调用**：如 `Core.Object.Exp/Loge` (191/192)、`Engine.Actor.Error/Sleep` (233/256)、`Engine.Canvas.DrawPortal` (480) 等。这些 native 有声明和 handler，但出货包的 bytecode 未调用，属正常死代码。

**bytecode 中 0 个未声明的索引**：所有 187 个出现在 bytecode 中的 native 索引都有对应的 `native(N)` 声明，说明 bytecode 生成器的 native 索引来源于声明表，可追溯。

### 4a.5 判定：编译器生成 native 调用时索引可否确定性产出

**可确定性产出。**

- 声明的 `native_index` 与 handler index 1:1 对应（226/226 一致，0 不一致）。
- 编译器只需在符号表中查找 `native(N)` 声明的 N，直接作为 bytecode 中的 native 索引发出。
- 差距：5 个 Editor/ScriptedTexture missing（472–476）无 handler，若编译器尝试生成对这些函数的调用，索引可产出但运行时无 handler 可分派；此类函数在出货 bytecode 中未出现（count=0），不影响现有包编译。

---

## 4. 路线图状态（第 4 步）

| 步 | 工作 | 判据 | 状态 |
|---:|---|---|---|
| 1 | 声明级 AST + 两小样本 UE2 容器 | 43 包 0 解析错误；目标包 AST↔DB 100% | ✅ 第 1 步 |
| 2 | **50/50 `.u` 容器泛化 + 三项口径修** | 50 包 bit-exact 往返；u8-vs-compact 判死；字节/state/var/生成脚本对齐 | ✅ 第 2 步 |
| 3 | **UE2 118/2 bytecode 指令编码逆向** | 50 包 18,965 个 UFunction 全部解析自洽，0 错误；opcode 表 + 覆盖率 CSV 已交付 | ✅ 第 3 步 |
| 4 | **231 `native(N)` → 586 handler 索引表接线** | 226 索引一致 0 不一致；5 missing (472–476) 已归因；187 bytecode 索引全在声明中 | ✅ 第 4 步 |
| 5 | 语句/表达式 AST + 符号表（含 state 体 2,616 函数） | 43 包语句级 0 错误 | 待办 |
| 6 | defaultproperties 默认对象/数组编码 | 由空块扩至复杂默认结构逐字节对照 | 待办 |
| 7 | 生成可加载 `.u` 候选并结构对账 | 与出货包结构对账；加载验证须另授权 | 待办 |

---

## 5. 交付与自检

新增/更新文件仅 `compiler/`：

| 文件 | 说明 |
|---|---|
| `COMPILER_FEASIBILITY_REPORT.md` | 本报告（第 1–4 步，含 §0 瑕疵修 + 第 3–4 步结果） |
| `COMPILER_UE2_ROUNDTRIP_50.csv` | 50 行 × 21 列，sum=26,638,196 B，`package` 已修为完整 stem，GUID 为原始 header 字节序 |
| `COMPILER_OPCODE_MAP_UE2_118.csv` | 256 行 opcode 映射（0x00–0xFF），含操作数编码、内存规则、50 包出现次数、样本证据 |
| `COMPILER_BYTECODE_COVERAGE_50.csv` | 50 行逐包 bytecode 覆盖率（函数/token/原生索引/尾字段） |
| `COMPILER_REOPENING_BYTECODE_TOKENS.csv` | 4 个 Reopening 函数逐 token/逐字节证据（162 行；含 FillInLines 75 token） |
| `COMPILER_NATIVE_INDEX_ALIGNMENT.csv` | 231 行 native(N) 声明 × 586 handler 对照结果（索引一致性、cls/name 对齐、bytecode 出现情况） |
| `uscript_bytecode.py` | UE2 118/2 bytecode 只读解码器（CLI + `--dump-reopening`） |
| `analyze_bytecode.py` | 50 包全量扫描 + 3 份 CSV 一键生成脚本 |
| `ue2_package.py` | 50/50 bit-exact UE2 118/2 容器编解码（步 2 产出） |
| `uscript_parser.py` | 43 包声明 AST + 2,616 state 体函数标注（步 2 产出） |
| `generate_language_surface.py` | 语言面 CSV 生成脚本（步 2 产出） |

**本步小瑕疵并入修：**
- **FillInLines token CSV**：第 3 步 `COMPILER_REOPENING_BYTECODE_TOKENS.csv` 因 `known_order` 检查 `outer_name` 导致 FillInLines 缺失（0 行），现已修复为按函数名匹配，FillInLines 75 token 完整补入，总计 162 行。
- **GUID 字节序注**：§1.2 已明确 CSV `guid` 列为原始 header 字节序（big-endian 显示），与 UELib CLI 输出一致，无需额外字节序转换。
- **CSV CRLF 口径统一**：`compiler/` 下全部 CSV 已统一为 LF 行结束符（无 CR），自检通过。

CSV 自检：UTF-8 无 BOM、无 CR、含逗号字段自动加引号、字段数=表头，50/43/256/162/231 行齐。

**提交推：** `rebuild/stp-ucc-trial`（fork `ousaki410/postal2`，基线 `fa1fd495`，本次提交基于 `fa1fd495`）。

**报告结束。**
