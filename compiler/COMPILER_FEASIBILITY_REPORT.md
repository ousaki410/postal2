# 编译线重启第 1 步 — 自写 UScript 编译器子集可行性与最小原型（自包含）

**分支：** `rebuild/stp-ucc-trial`　**基线 HEAD：** `0c212969`（2026-12-27 实查）  
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3ad3289a75b0e02ac7c2f16784f3770a2`；**fork：** `ousaki410/postal2`  
**产出目录：** `compiler/`（本报告 + 3 份原型脚本 + 4 份 CSV/JSON）  
**铁律：** 只读分析 + 新产出仅入 `compiler/`；不改 `analysis/`、`native/`、`runtime/`、`code/`、`rebuild/`、`game/`、`ref/`；**不启动游戏**；`.u` 验证靠与出货包字节对照（只读）。  
**证据等级：** `符号表实锤`（`.u` 包头/表字节、DB 逐行计数、原型实跑输出）、`脚本实锤（file:line）`（`rebuild/` `.uc` 与既有报告）、`静态推断`（路线图/风险）、`未验证`（可加载 `.u`、bytecode 编码）。

---

## 0. 结论速览

| 题眼 | 结论 | 等级 |
|---|---|---|
| 语言面 | `rebuild/` 43 包 / 2,331 `.uc`（13,177,293 B）原型 AST 解析 **0 错误**：2,330 类声明、11,530 函数/事件声明、11,674 变量声明、2,249 const、102 enum、181 struct、1,312 state、2,156 defaultproperties、64 replication、231 `native(N)` 声明、43 `cpptext`、211 `#exec`、92 operator 声明、104 `auto state`、442 `ignores`、640 `array<>` | 符号表实锤 |
| `.u` 字节面 | **首次实现 UE2(118/2) 容器位精确往返**：`AWGame.u` 574 B 与 `ReopeningJune2016Scr.u` 6,895 B 均 **bit-exact roundtrip = true（diff bytes=0）**；覆盖包头 64 B / names / imports / exports / serial 区切片；**bytecode 指令编码与函数表布局仍黑盒** | 符号表实锤 |
| 最小子集目标包 | `ReopeningJune2016Scr`（6,895 B，56 names / 29 imports / 26 exports，4 类 / 4 函数 / 6 属性）。理由：非依赖闭包中最小可编译语义包（4 类全有函数体，覆盖 `var(Action)`、函数体、`Super`、`ForEach`、`defaultproperties`），`AWGame`/`AWWrapGame` 仅 dummy class 无函数体，适合作容器回归而非语言面样板 | 符号表实锤 |
| 原型对账 | 4/4 类 + 4/4 父类 + 4/4 函数 + 6/6 属性 **零差异**；UE2 容器 6,895 B 逐字节往返 **0 diff** | 符号表实锤 |
| 可行性与边界 | **声明级词法/AST/容器编码可行（已证）**；**语句级 bytecode 生成尚不可行**：`__NFUN_*` 11,000+ 混淆与 bytecode 指令字/函数表/编译期常量折叠均无出货 `.u` 逐字节解码 | 静态推断 + 未验证 |

---

## 1. 可行性盘点

### 1.1 语言面普查（43 包实际使用）

证据：`compiler/COMPILER_LANGUAGE_SURFACE.csv`（43 行 × 21 列，逐包文件数、AST 各声明计数、native/cpptext/#exec/state 特性、字节数）与 `compiler/uscript_parser.py` 实跑。下列计数为逐类 AST 声明计数（非正则估值），特性列用逐文件正则实查：

| 面 | 计数 | 备注 / 证据 |
|---|---:|---|
| 包 / `.uc` 文件 / 字节 | 43 / 2,331 / 13,177,293 | `rebuild/*/Classes/*.uc`（含 2 个 UTF-16 LE BOM 文件，原型已解码） |
| `class` 声明 | 2,330 | 1 个文件以 `#exec` 起始无 class；2,331 − 1 = 2,330（与旧统计 2,312 差异系原型覆盖 `notplaceable;` 同一行等旧正则漏检；逐文件对账见 CSV） |
| `function` / `event` 声明 | 11,530 | DB v5100 全量 18,965（含 9 个 PL 包骨架与重复函数导出）；`rebuild/` 43 包 AST 11,530 |
| `var` 声明 | 11,674 | DB v5100 `properties` 10,354（DB 仅导入部分包属性）；var flags 实查：`localized` 1,388、`const` 315、`globalconfig` 265、`transient` 230、`travel` 215、`config` 139、`private` 39、`native` 34、`protected` 11、`editinline` 7、`export` 7、`input` 6、`deprecated` 4、`editconst` 3、`edfindable` 1 |
| `const` / `enum` / `struct` 声明 | 2,249 / 102 / 181 | 文件级：371 const 文件、64 enum 文件、83 struct 文件；`struct Plane extends` 等继承 2 处 |
| `state` / `auto state` / `ignores` | 1,312 / 104 / 442 | DB v5100 `states` 1,404（43 包 DB 1,162） |
| `defaultproperties` 块 | 2,156 | 含空块与对象/数组默认值；非 tagged 属性流编码黑盒 |
| `replication` 块 | 64 | `rebuild/Postal2Game/Classes/P2Pawn.uc` 等 |
| `native(N)` 声明 | 231 | 分布在 3 个包；`native` 函数/事件文件 219 个；native 注册表 586（`native/08_NATIVE_REGISTRY_MAP.csv`） |
| `cpptext` 块 | 43 | 每包 1 处 C++ 嵌入文本（编译器应跳过而非丢弃元数据） |
| `#exec` 指令 | 211 | 如 `#exec TEXTURE IMPORT NAME=... FILE=Textures\...dds` |
| `operator` / `preoperator` / `postoperator` 声明 | 92 | 对应 DB `function_type='operator'` 92 |
| `array<>` 类型 | 640 | 泛型容器语法 |
| 语句层关键字（需 bytecode） | `if` 28,265、`return` 7,261、`for` 6,217、`break` 2,270、`case` 2,255、`spawn` 919、`new` 891、`while` 730、`switch` 643、`foreach` 318、`super` 258、`assert` 103、`continue` 95、`goto` 22 | 仅 lex+balanced-brace，**不生成 bytecode** |

**最小子集边界（声明级，已实跑）**：lex（UTF-8/UTF-16 LE/BE、注释、字符串、数字、标点）+ `class`/`const`/`enum`/`struct`/`var`/`function`/`event`/`state`/`replication`/`defaultproperties`/`cpptext` AST + 括号平衡。不做：语句 AST、表达式类型检查、默认属性值编码、bytecode 生成、`.u` 可加载保证。

### 1.2 `.u` 字节面：已可逆 vs 黑盒

证据：`compiler/ue2_package.py` 实跑 `AWGame.u`、`ReopeningJune2016Scr.u`；`code/CODE_USA_PARSE_REPORT.md` §1–§4；`code/CODE_GAMESTATE_TRAVEL_REPORT.md` §1.1–§4；第 4 步 `code/usa_*.csv`。

| 区域 | 状态 | 依据 / 验证 |
|---|---|---|
| 文件头 64 B（magic `0x9E2A83C1`、Version `118/2`、flags、Names/Exports/Imports 计数与偏移、GUID 16 B、generations 12 B） | **已可逆** | `AWGame.u` 574 B 与 `ReopeningJune2016Scr.u` 6,895 B 头区逐字节往返 `diff=0` |
| Names 表（`u8 len` + ASCII/UTF-8 名 + NUL + `u32 flags`；与 UELib `names.tsv` offset/flags 逐项吻合，19/19 + 56/56） | **已可逆** | `AWGame.u` names 64..307 与 UELib 完全一致；`ReopeningJune2016Scr.u` names 64..948 |
| Imports 表（UE2 固定 7 B/项：`u8 class_package` + `u8 class_name` + `i32 outer FPackageIndex` + `u8 object_name`；6/6 + 29/29 与 UELib `imports.tsv` 一致） | **已可逆** | `AWGame.u` imports 502..544；`ReopeningJune2016Scr.u` 6317..6520 |
| Exports 表（UE2 15 B/项示例：7 compact signed ints [class, super, outer, 3×0] + `u32 ObjectFlags` + compact SerialSize + compact SerialOffset；2/2 + 26/26 与 UELib `exports.tsv` 一致） | **已可逆（AWGame 与 ReopeningJune2016Scr 样本）** | `AWGame.u` exports 544..574；`ReopeningJune2016Scr.u` 6520..6895。注意：变长 name/flags 在大包中需按 UELib 表逐项泛化，见风险 §4.2 |
| Serial 区按 export `serial_offset`/`serial_size` 切片 | **已可逆（结构）** | 两包全部 export 区间无 gap/overlap；对象属性 tag 流见第 6 步 `CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv`（13,372 行） |
| 属性 tag 流（UE1 风格 FCompactIndex + `info` 类型/size pack + 默认值 `Identical` 省略） | **样本已解码、一般情形部分可逆** | `code/CODE_USA_PARSE_REPORT.md` §1.2；第 6 步 24,021 export/218,224 tag 全解析；非零自定义 struct/array 边界未穷尽 |
| **bytecode 指令编码** | **黑盒（核心阻塞）** | 仅有 `__NFUN_*` token→handler 身份 187/187（`native/NATIVE_WEAPONS_TOKEN_REPORT.md` §4.1），无指令字长度/操作数编码/跳转偏移序列化表；`native/NATIVE_DECL_RECONCILIATION_490.csv` 仅声明-索引映射 |
| **函数表 / UFunction 布局（导出表之外）** | **黑盒** | 类 export serial 内的函数列表、state 表、C++ vtable 布局无逐字节解码；`UClass::Bind 0x81283e0` 仅框架 |
| **defaultproperties / 对象默认值序列化** | **黑盒** | 2,156 块的嵌套对象/数组/静态网格默认值编码未逐字节对照（如 `GameSinglePlayer.uc:856-1001` `PlayerInvList`） |
| **cpptext / #exec / 编辑期 metadata** | **黑盒 / 可跳过** | 43 `cpptext`、211 `#exec` 属编辑期或 C++ 嵌入，出货 `.u` 中无对应可执行语义 |

### 1.3 最小子集验证包与判据

选 **`ReopeningJune2016Scr`**（`game/POSTAL 2/System/ReopeningJune2016Scr.u`，6,895 B）：非 dummy、4 类/4 函数/6 属性全有源码与 DB 对应，覆盖 `var(Action)`、函数体、`Super`、`ForEach`、条件分支、`defaultproperties`；`AWGame.u`/`AWWrapGame.u` 仅作容器回归（574/580 B dummy class）。

**成功判据（本步全部满足）**：① 容器 4 区往返 bit-exact（diff=0）；② AST 对 DB 类/父类/函数/属性 100% 匹配，0 解析错误；③ 范围限定为声明级 + 容器级，不宣称产出可加载 `.u`。

---

## 2. 最小原型（已实现并实跑）

| 文件 | 职责 |
|---|---|
| `compiler/ue2_package.py` | UE2 118/2 容器编解码：`read_compact`/`write_compact`、64 B 头、names、imports、exports、bit-exact round-trip 自检 |
| `compiler/uscript_parser.py` | 词法 + 声明 AST（UTF-8/UTF-16 LE/BE、注释、字符串、括号平衡） |
| `compiler/reconcile_db.py` | 单包 AST ↔ `database/postal2_reverse.sqlite3` 逐类/父类/函数/属性/state 对账 |
| `compiler/prototype_step1.py` | 驱动：跑 `ReopeningJune2016Scr`，写 3 份产物并打印对账与容器结果 |

**实跑输出（`python3 compiler/prototype_step1.py`，退出码 0）**：
```text
PROTOTYPE ReopeningJune2016Scr AST_ROWS 18 PARSE_ERRORS 0
DB_RECONCILE {"parser_errors": 0, "classes": 4, "functions": 4, "properties": 6, "states": 0}
UE2_ROUNDTRIP {"package": "ReopeningJune2016Scr", "file": "game/POSTAL 2/System/ReopeningJune2016Scr.u", "size_bytes": 6895, "version": "118/2", "flags": "0x1", "name_count": 56, "import_count": 29, "export_count": 26, "header_offset": 64, "names_end": 948, "import_offset": 6317, "imports_end": 6520, "export_offset": 6520, "exports_end": 6895, "bit_exact_roundtrip": true}
```
`AWGame.u` 额外回归：`python3 compiler/ue2_package.py "game/POSTAL 2/System/AWGame.u"` → `574 B / 19 names / 6 imports / 2 exports / BIT-EXACT_ROUNDTRIP: True (diff bytes=0)`。

**全树压力测试（43 包 2,331 文件）**：原型声明解析 **0 语法错误**，生成 AST 2,330 类 / 11,530 函数 / 11,674 变量 / 2,249 const / 102 enum / 181 struct / 1,312 state / 2,156 defaultproperties / 64 replication（与 CSV 合计一致）。

**41 个 DB 覆盖包对账汇总**（`Setup`/`WorkshopSample` 为 `rebuild/` 独有 21 文件无 DB 对应；DB 的 9 个 PL 包仅骨架不入 `rebuild/`）：AST 2,309 类 vs DB 2,310（匹配 2,282，差异集中在大小写 `Keypoint`/`KeyPoint`、`catinv`/`CatInv` 及 28 个 AST 独有旧类）；AST 函数 11,486 vs DB 16,595（匹配 11,444；DB 多出的是重复函数导出与空名条目）；AST 属性 11,606 vs DB 10,354（匹配 9,639）。差异明细留作后续规范化，不影响最小包 100% 对账。

### 2.1 伴随 CSV / JSON

| 文件 | 行/内容 | 说明 |
|---|---|---|
| `compiler/COMPILER_LANGUAGE_SURFACE.csv` | 43 行 × 21 列 | 逐包语言面与语法特性计数 |
| `compiler/COMPILER_PROTOTYPE_AST.csv` | 18 行 × 7 列 | `ReopeningJune2016Scr` AST 逐声明（类/变量/函数/defaultproperties） |
| `compiler/COMPILER_UE2_ROUNDTRIP.csv` | 1 行 × 15 列 | 6,895 B 容器对账与 bit-exact 结果 |
| `compiler/COMPILER_PROTOTYPE_RECONCILE.json` | 4/4 类+4/4 函数+6/6 属性 | AST↔DB 零差异机器可读结果 |

---

## 3. 路线图（原型 → 产出 `.u`）

| 步 | 工作 | 判据 | 风险 |
|---:|---|---|---|
| 1 ✅ | 声明级 AST + UE2 容器编解码 | 43 包 0 解析错误；`AWGame.u`/`ReopeningJune2016Scr.u` bit-exact roundtrip；目标包 AST↔DB 100% | 已完 |
| 2 | **泛化 exports/names/imports 到全部 50 个 .u** | 50/50 包 bit-exact round-trip（names/imports/exports 逐项与 UELib `*.tsv` 对齐，含大包变长 name 与不同 flags） | 中：大包 export 布局是否与小包 15 B 固定式一致须逐包实测；当前仅两小包证明 |
| 3 | **native(530) → 586 handler 索引表接线** | 231 个 `native(N)` 声明 100% 解析到 `native/08_NATIVE_REGISTRY_MAP.csv` 的 handler 名/地址；未覆盖的 N 显式报错 | 低：注册表已全量（586 index），但部分声明编号与运行时表可能有别名 |
| 4 | **语句/表达式 AST 与符号表（类型/作用域/继承闭包）** | 43 包 2,331 文件语句级解析 0 错误；`if`/`for`/`foreach`/`switch`/`new`/`spawn` 全建 AST；`var` 属性按 `class_inheritance` 传递闭包展开 | 中：`__NFUN_*` 仅出现在 PL 9 包反编译骨架，43 包 `rebuild/` 源码为可读 UScript，但 `goto`/`operator` 需特例 |
| 5 | **bytecode 指令字逆向（最关键黑盒）** | 从出货 `.u` 的 `UFunction` 导出逐字节解码至少 1 个简单函数（如 `DialogMikeJSteme.FillInLines` / `ACTION_LinkSkelAnim.InitActionFor`），建立 opcode 表 + 操作数宽度 + `EX_PushString`/`EX_FinalFunction`/`EX_Jump` 等控制流编码，并用反汇编交叉核对 `native/NATIVE_ENGINE_SERIALIZE_REPORT.md` | **高**：当前无指令字逐字节解码，仅 `__NFUN_*` token→handler 身份映射；预计为全程最大工作量与风险点 |
| 6 | **defaultproperties / 对象默认值编码** | `ReopeningJune2016Scr` 4 个空块先过；再扩到 `GameSinglePlayer.uc:856-1001` 等复杂 `PlayerInvList`/`TakeFromPlayerList`/`LoadoutDays` 默认结构，逐字节与出货 `.u` 对照 | 中高：UE1 tag 流与 CDO 默认省略规则需按对象逐项核对 |
| 7 | **生成可加载 .u 并验证** | 产出 `ReopeningJune2016Scr.u` 候选 → 与出货包结构对账（头/names/imports/exports 顺序、GUID、serial_offset）、符号与 tag 流对照；**加载性验证须另行授权**（不启动游戏） | 极高：单包结构对账成功 ≠ 引擎 `ULinkerLoad` 可接受；生成阶段必须保留只读边界 |

### 4.1 黑盒清单与优先级
1. **bytecode 指令编码（P0，最大风险）**：proto 无法生成可执行函数体；`__NFUN_*` 187/187 是 handler 身份而非 bytecode 序列化规范；`native/NATIVE_OPERATOR_PAIRING_REPORT.md` 仅 105/105 声明配对。
2. **UFunction / state 表布局（P0）**：类 export serial 中函数入口/state 表的字节格式未解码（`UClass::Bind 0x81283e0` 仅有符号）。
3. **defaultproperties 默认对象/数组值编码（P1）**：2,156 块，UE1 未重构 tag 流可解码但自定义 struct/默认值省略需逐类核对。
4. **大包 exports 变长泛化（P1）**：`AWGame.u`/`ReopeningJune2016Scr.u` 两小包 15 B/项 bit-exact，但 50 包完整泛化待步 2 验证。
5. **编辑期数据 `#exec`/`cpptext`（P2）**：211 + 43 处，出货运行时 `.u` 中无对应，按跳过处理并保留原 `.uc` 元数据即可。

### 4.2 诚实声明
- 本步**未产出可加载 `.u`**，未启动游戏，未对 `game/` 做任何写入；原型仅验证“声明解析 + UE2 容器字节级往返 + DB 对账”。
- 既有 UCC 双死证据保留：`rebuild/UCC_STP_TRIAL2_REPORT.md`（apt 无 wine32，32-bit PE 安装器/UCC.exe 无法运行）与 UT2004 ucc ABI 不兼容结论不变。
- 后续任一步若需加载验证或触碰封存树，均须单独授权。

---

## 5. 交付与自检
新增文件仅 `compiler/` 下：`COMPILER_FEASIBILITY_REPORT.md`、`ue2_package.py`、`uscript_parser.py`、`reconcile_db.py`、`prototype_step1.py`、`COMPILER_LANGUAGE_SURFACE.csv`、`COMPILER_PROTOTYPE_AST.csv`、`COMPILER_UE2_ROUNDTRIP.csv`、`COMPILER_PROTOTYPE_RECONCILE.json`。CSV 均为 UTF-8 无 BOM、无 CR、含逗号字段自动加引号、字段数=表头；报告/原型实跑输出与 CSV 逐项一致。提交推 `rebuild/stp-ucc-trial`。

**报告结束。**
