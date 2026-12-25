# 代码层第 3 步 — Paradise Lost 9 包盘点、UELib 骨架补齐与冲突定性（CODE_PL_PACKAGES_REPORT）

**日期**：2026-12-24（初版）/ 2026-12-25（②小返修）  
**工程根**：`/home/ou/Projects/postal_rebuilt`  
**上游 / fork**：`wxm0394/postal2` main `b266c9e3ad3289a75b0e02ac7c2f16784f3770a2`；fork `ousaki410/postal2` 分支 `rebuild/stp-ucc-trial`，本次返修基线 HEAD `e1835ac0eaa8bfba3e5ac26d5b88c76340dc61a7`（2026-12-25 实查；本小返修在此基础上仅改 `code/CODE_PL_PACKAGES_REPORT.md` 与 `code/pl_package_inventory.csv`）  
**只读边界**：`game/` 本体只读，未启动游戏；**未修改 `rebuild/` 已封存 43 包/2331 `.uc` 树**，新产出全落独立暂存区 `code/pl/skeletons/`（9 个独立包目录）+ `code/pl/logs/` + 本报告与两份 CSV。UELib 源码仅构建于 `/tmp/opencode/uelib_112`（未写入工程、未安装系统）。  
**反编译工具**：EliotVU UELib **1.12.0**（tag `1.12.0`，net8.0 构建；本机 .NET SDK 8.0.428，为适配在 `/tmp` 副本中把目标框架裁为 net8.0 并给 `UEnumDecompiler.FormatNames()` 加 1 行 `Names==null` 空指针保护，仅此 2 处构建/健壮性补丁，反编译算法未改）。  
**骨架等级声明（铁律）**：UELib 输出含 `__NFUN_*` 混淆运算符、`@NULL` 局部类型、`goto`、空 `function ();` 构造与 `/* Array type was not detected. */`；**以下所有产出均为“反编译骨架（skeleton）”，不是可编译 UnrealScript，绝不宣称源码还原完成**。  
**伴随 CSV**：`code/pl_package_inventory.csv`（9 行）、`code/pl_class_inventory.csv`（467 行）。  
**证据等级**（仅四种）：`符号表实锤`（`.u` 包头/SHA/导出项、`usagi` lint 输出、数据库逐行计数、CSV 自检脚本）、`反汇编推断`（本步未用）、`脚本实锤（file:line）`（源码/配置行对照）、`未验证`（需游戏运行时/UCC 编译）。

---

## 0. 结论速览

| 题眼 | 结论 | 等级 |
|---|---|---|
| **9 包盘点与类/函数总数** | 9 个 `.u` 共 **467 个 Class 导出**（与数据库 `classes` 表 2777 中 PL 9 包的 467 行**逐包完全一致**）、**2370 个 Function 导出**（与数据库 `functions` 表逐包完全一致；与既有 `decompiled_functions/` 的 2370 个函数体文件 1:1 对账）。全部 467 类的父类闭包已在数据库 2777 类中闭合：按 `class_inheritance.parent_class_id` 传递闭包复算，**文件口径（9 `.u`）与实际加载口径（8 个 DLC 包）外部祖先代码包并集均为 21 个**（20 个主游戏包 + `PLBase`），并有 217 条未解析导入（多为 `.utx/.ukx/.uax`）资源包。 | 符号表实锤 |
| **PLGame 双 payload 冲突定性** | **同版本（均 `118/2`、`AllowDownload`）、不同内容/不同 GUID 的编译变体**；328,643 B `(name_conflict)_PLGame.u` 是内部包名同为 `PLGame` 的早期快照（28 类 / 171 函数，GUID `3E7D40B949F5872DF3822F818FEC0F3F`），452,851 B `PLGame.u` 是**实际加载版**（35 类 / 235 函数，多出 `TWP*` 7 类，GUID `0CF5F0CE449FB538E19E01A0D676A120`）。证据：`Default.ini:34 DefaultGame=PLGame.PLGameInfo`、`PLGame.int:2`、`WorkshopInfoDLC.int:2-3`、`DefUser.ini:3` 全部写 `PLGame.*`；`PLShell.u` 与 `PLGame.u` 的导入项均指向 `PLGame.*` 而 `(name_conflict)_PLGame.u` 的导入表无任何 `PLGame.*` / `PLShell.*` 类引用。GUID 全报告与 CSV 统一为 UELib `Guid.ToString` 写法（包头偏移 `0x24` 起每 4 字节小端读 uint32 后按大端 hex 输出、4 段顺次拼接）。运行时实例化未实测（**未验证**）。 | 符号表实锤 + 脚本实锤（file:line） |
| **反编译产出与骨架质量** | 9 包共 **726 个 `.uc` 文件**（467 类骨架 + 259 函数分组文件，逐函数头 2370 条），**0 空输出、0 崩溃、0 找不到对象**。UELib stdout 有 **437** 行 `Couldn't acquire array type` / stderr 有 **435** 行 `PropertyTag value size error` + 12 行 `PLPawns.CashierDialogPawn` 异常堆栈 = **447 stderr 行**（对账见 §3.2）；类骨架中 200 文件含 434 处 `/* Array type was not detected. */`；函数中 225/259 文件含 **10,870** 处 `__NFUN_*`、615 处 `@NULL`、207 行 `goto`。 | 符号表实锤 |
| **usagi lint（逐包/联合）** | 逐包求和与联合 lint 完全一致：**462 error（全部 `syntax`）+ 264 warning（全部 `parse`）**，0 类被识别（`project: 0 classes`）。按既往规矩可等价规范化的只有 201 处 `function ();` 空构造声明可删除；其余 `__NFUN_*`/`@NULL`/`goto`/未知类型/数组默认值无法在不重构反编译器或补齐 UCC 签名库的前提下清零。**未把任何 skeleton 并入 `rebuild/` 43 包树，43 包 lint error=0 保持不变**。 | 符号表实锤 |
| **9 包补齐后完整度（双口径）** | **文件口径**：主游戏 41 + DLC 9 = **50/50 个 `.u` 文件已全导出**（含冲突快照 `(name_conflict)_PLGame.u`，骨架覆盖数据库 2777/2777 类行、18965/18965 函数行，2742 个不同类名）；**实际加载口径**：排除冲突快照后 **49 个不同包**（主游戏 41 + DLC 8，PLGame 双 payload 只加载 452,851 B 版），对应数据库 **2749/2777 类行、18794/18965 函数行**（2742 个不同类名）。**可编译 UnrealScript 完整度仍只限已封存 `rebuild/` 43 包/2331 `.uc` + v1407 参考 42 包**，本 9 包仅骨架，**仍未 UCC 编译**。资源包（`.utx/.ukx/.uax/.fuk` 等）不在本步。 | 符号表实锤 + 未验证（编译） |

---

## 1. 9 包盘点（大小 / 类数 / 父类闭包 / 依赖）

`code/pl_package_inventory.csv` 逐包列出 `.u` 大小、SHA-256、包头版本/四项计数/GUID（统一 UELib `Guid.ToString` 写法）、UELib 导出类/函数数、数据库类数、父类闭包三元组（A 含自身去重祖先类名数 / B 排除自身包同名后的去重外部祖先类名数 / C 外部祖先代码包数）、未解析导入、lint 与文件数。逐包摘要：

| # | 包 | `.u` bytes | UELib 类 / 函数 | DB 类 / 函数 | 父类闭包 A / B / C | 未解析导入 | lint err / warn | `.uc` 文件 |
|---:|---|---:|---:|---:|---|---:|---:|---:|
| 1 | PLBase | 44,158 | 11 / 31 | 11 / 31 | 31 / 20 / 8 | 7 | 14 / 4 | 18 |
| 2 | PLFX | 177,214 | 69 / 78 | 69 / 78 | 105 / 36 / 9 | 16 | 44 / 51 | 95 |
| 3 | PLInventory | 301,864 | 99 / 211 | 99 / 211 | 150 / 51 / 8 | 57 | 64 / 73 | 137 |
| 4 | PLPawns | 1,580,871 | 180 / 1,537 | 180 / 1,537 | 263 / 83 / 15 | 71 | 187 / 104 | 291 |
| 5 | PLGame | 452,851 | 35 / 235 | 35 / 235 | 80 / 45 / 10 | 24 | 54 / 8 | 62 |
| 6 | PLShell | 175,926 | 20 / 86 | 20 / 86 | 41 / 21 / 4 | 4 | 36 / 2 | 38 |
| 7 | (name_conflict)_PLGame | 328,643 | 28 / 171 | 28 / 171 | 70 / 42 / 10 | 27 | 41 / 8 | 49 |
| 8 | RevSkr01 | 23,673 | 9 / 15 | 9 / 15 | 21 / 12 / 7 | 7 | 14 / 2 | 16 |
| 9 | RevSkr02 | 17,528 | 16 / 6 | 16 / 6 | 23 / 7 / 4 | 4 | 8 / 12 | 20 |
| | **合计** | **3,102,728** | **467 / 2,370** | **467 / 2,370** | **逐包可复算；文件口径与实际加载口径外部祖先代码包并集均 21 个** | **217** | **462 / 264** | **726** |

**对账**：`11+69+99+180+35+20+28+9+16=467` ✔；`31+78+211+1537+235+86+171+15+6=2370` ✔；`18+95+137+291+62+38+49+16+20=726` ✔；`14+44+64+187+54+36+41+14+8=462` ✔；`4+51+73+104+8+2+8+2+12=264` ✔；逐包 B（外部祖先类名去重、排除自身包同名）`20+36+51+83+45+21+42+12+7=317`；逐包 C（外部祖先代码包数）`8+9+8+15+10+4+10+7+4=75`（按包求和，非并集）；A−自身类数=B 逐包成立（`31=11+20`、`105=69+36`、`150=99+51`、`263=180+83`、`80=35+45`、`41=20+21`、`70=28+42`、`21=9+12`、`23=16+7`）。`70 = 28 + 42` 而非 `28 + 45`：冲突快照 28 个自有类名中有 3 个（`PLStatsScreen`、`PLMapScreen`、`PLHud`）与 `PLGame` 同名，按去重类名口径同时属于自身与外部，因此 A 中不重复计入，B=42 而非明细包计数和 45。

- 全部 9 包包头版本均 `118/2`，flags `0x1:AllowDownload`；`header_names/exports/imports` 见 CSV。
- **父类闭包方法与口径（按 DB `class_inheritance.parent_class_id` 传递闭包复算）**：从每包自有类 `class_id` 出发沿 `parent_class_id` 上行至 NULL，按 `class_id` 记外部祖先包、按类名去重记祖先类名。三元组定义：
  - **A = ancestor class names incl own**：自有类名 ∪ 外部祖先类名（去重）的并集大小，A = 自有类数 + B；
  - **B = external ancestor class names excl own**：排除自身包已有同名类后的去重外部祖先类名数（不是 A−1）；
  - **C = external ancestor packages**：外部祖先代码包数（不含自身包）。
  以 `PLBase` 为例：A=**31**（11 自有 + 20 外部）、B=**20**、C=**8**（BasePeople(3);Core(1);Engine(5);FPSGame(1);FX(1);GameTypes(5);MultiBase(1);Postal2Game(3)），与 CSV `parent_closure_count` 及 `parent_closure_external_packages` 完全一致。9 包逐包 A `31/105/150/263/80/41/70/21/23`、B `20/36/51/83/45/21/42/12/7`、C `8/9/8/15/10/4/10/7/4`。**文件口径（9 `.u`）与实际加载口径（8 个 DLC 包）外部祖先代码包并集均为 21 个**：20 个主游戏包（`AIPack, AWInventory, AWPStuff, AWPStuffToo, AWPawns, BaseFX, BasePeople, Core, Engine, FPSGame, FX, GameTypes, Inventory, MoreGame, MultiBase, People, Postal2Extras, Postal2Game, Shell, UWindow`）+ `PLBase`（作为 `PLGame`/`RevSkr01` 等的已加载 PL 包内部依赖；`PLGame` 仅作为冲突快照 `(name_conflict)_PLGame.u` 的跨变体祖先出现，不构成新的外部祖先包），**0 处父类断裂**（全部落在既有 2777 类数据库内）。逐包外部祖先类名按包归属明细见 CSV `parent_closure_external_packages` 列。
- **未解析导入 217 条**：与 `package_imports.resolution_status='unresolved'` 一致；逐包列表见 CSV 的 `unresolved_resource_imports` 计数，实际名称可在 `database/postal2_reverse.sqlite3` 按 `package_id` 查询。绝大部分为 `.utx/.ukx/.uax` 资源包（如 `MrD_PL_Tex`、`PLHud`、`WeaponSounds`、`PLWeapons`、`PLCharacters`）。这些不是 `.u` 代码包，故不构成 9 包代码闭包缺口；资源包不在本步交付范围。

### 1.1 既有数据库与反编译函数体对账

- `database/postal2_reverse.sqlite3`（source_set `v5100_Linux`，**文件口径 50 个 `.u` 包**；实际加载口径为 49 个不同包，见 §4.1）：`classes` **2777** 行，`functions` **18965** 行；其中 PL 9 个 `.u` 文件 `classes` **467** 行、`functions` **2370** 行、全部 `native_status='script'`（**native 声明数 = 0**；全库 490 个 native 行均在主游戏 41 包）。
- `decompiled_functions/paradise_lost__*`（9 目录）现有函数体 `.uc` 共 **2370** 个，与本次 UELib `obj list` 读出的 2370 个 `Function'` 导出及数据库 2370 行**三方 1:1 对账**（且各目录 `Performing command:` 头逐文件唯一）。本步重新用 UELib 1.12.0 导出得到同样的 **2370 条非空函数体**，可视为对该既有语料库的独立复现。

---

## 2. PLGame 双 payload 冲突定性

### 2.1 包头与内容差异（符号表实锤）

| 项 | `(name_conflict)_PLGame.u` | `PLGame.u` |
|---|---|---|
| 大小 | 328,643 B | 452,851 B |
| SHA-256 | `1922ebc74eb22a2168c71566baadf50163e77e1ebed4c5473e43f1a1dc9a8d82` | `e855964494800f57f9439513e0cd1e877bc2516a7bc5a984cd50261b5a399efa` |
| 包头版本 / flags | `118/2` / `0x1:AllowDownload` | `118/2` / `0x1:AllowDownload` |
| GUID（统一 UELib `Guid.ToString` 写法） | `3E7D40B949F5872DF3822F818FEC0F3F` | `0CF5F0CE449FB538E19E01A0D676A120` |

**GUID 字节序说明**：包头 `FPackageFileSummary.Guid` 位于偏移 `0x24`（16 字节）；UELib `Guid.ToString()` 将每 4 字节按小端读为 uint32、再以大端 hex 输出并顺次拼接 4 段（等价把文件 16 字节按 4 字节分组各自反转）。本报告与 `code/pl_package_inventory.csv` 的 `package_guid` 列**全部统一为此写法**。若按文件原始连续 16 字节直接大写 hex，则 `(name_conflict)_PLGame.u` 为 `B9407D3E2D87F549812F82F33F0FEC8F`、`PLGame.u` 为 `CEF0F50C38B59F44A0019EE120A176D6`（仅作字节序对照，不作为交付主键）。
| 内部 Names / Exports / Imports | 2109 / 961 / 874 | 2310 / 1316 / 953 |
| Class 导出（UELib） | 28 | 35（多 `TWPCheatManager, TWPDudePlayer, TWPGameInfo, TWPGameState, TWPHud, TWPPostalDude, TWPStatsScreen` 7 类） |
| Function 导出（UELib） | 171 | 235（多 64 条，含 `TWP*` 与 `PLGameInfo.QuitGame` 等） |
| `PLGameInfo` 内 `GameStateClass` | `Class'(name_conflict)_PLGame.PLGameState'` | `Class'PLGame.PLGameState'` |
| `PLGameInfo.PostTravel` 中 `Days[0]` | `DayBase'(name_conflict)_PLGame.DayBase27'` | `DayBase'PLGame.DayBase48'` |
| 导入表中 `Class'PLGame.*` / `Class'PLShell.*` | **0 处** | **35 处**（含 `PLGame.PLGameInfo`、`PLGame.TWPGameInfo`、`PLGame.PLStatsScreen` 等） |

**结论**：两个文件**不是版本新旧 split（同 `118/2` 引擎包版本），而是同一包名 `PLGame` 的两套不同编译内容**——`(name_conflict)_PLGame.u` 是带 `(name_conflict)_` 重命名以避免同目录重名的旧/备选快照，内部包名仍是 `PLGame`；`PLGame.u` 是注册并被引用的当前编译版。辅助差异证据：`PLGame.PLGameInfo.EndOfGame` 在两包中函数体相同；而 `PLGame.u` 的 `PLGameInfo` 还多了 `LoadoutDays` 默认值与 `TWP*` 完整分支，显示它是功能更全的后期变体。

### 2.2 哪个是实际加载的（脚本实锤 + 符号表实锤）

- `game/POSTAL 2/Paradise Lost/System/Default.ini:34`：`DefaultGame=PLGame.PLGameInfo`；`:279-326` 的两组 `EditPackages` 均含 `EditPackages=PLGame`（无 `(name_conflict)_PLGame`）。
- `game/POSTAL 2/Paradise Lost/System/PLGame.int:2`：`Object=(Name=PLGame.PLGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)`；`WorkshopInfoDLC.int:2-3` 注册 `PLGame.PLGameInfo` 与 `PLGame.TWPGameInfo`（`TWP*` 仅存在于 452,851 B 的 `PLGame.u`）。`DefUser.ini:3`：`Class=PLGame.PLPostalDude`。
- 静态引用闭合：本步 UELib `obj list` 显示 `PLGame.u` 与 `PLShell.u` 的导入项指向 `PLGame.*`（35 处）；`(name_conflict)_PLGame.u` 的导入表**没有任何 `Class'PLGame.*` 或 `Class'PLShell.*`**，且它自己的 `PLGameInfo` 默认值反而写 `StatsScreenClassName="PLGame.PLStatsScreen"`、`MapScreenClassName="PLGame.PLMapScreen"`（指向 452,851 B 包中的类）。
- **定性**：`PLGame.u`（452,851 B / 35 类 / 235 函数）是**实际加载的 PLGame 包**；`(name_conflict)_PLGame.u`（328,643 B / 28 类 / 171 函数）是同包名冲突旧快照，保留在 `code/pl/skeletons/(name_conflict)_PLGame/` 供对照，**不并入重建树**。运行时引擎实际加载哪份文件（按 `appFindPackageFile` 路径搜索）**未验证**（本步不启动游戏）。

---

## 3. 反编译导出、骨架质量与 lint

### 3.1 产物与命令

- 落点：`code/pl/skeletons/<Package>/<Class>.uc`（467 个类骨架）+ `code/pl/skeletons/<Package>/<Class>.functions.uc`（259 个函数分组文件，每组逐函数保留 `// obj decompile <pkg>.<Class>.<Func>` 或 `// obj decompile <pkg>.<Class>.<State>.<Func>` 命令头，共 2370 条）。每文件首行/注释明确标注 `SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript`、工具与源包。
- 命令构造：先 `obj list` 提取 `Class'<pkg>.<Class>'` 与 `Function'<pkg>.<Class>[.<State>].<Func>'`（UELib `obj list Class` 无输出，故用 `obj list` 全表过滤），再对每包一次 stdin 批量 `obj decompile <path>`；`re.split("^Performing command: '")` 1:1 拆分回包，0 空输出，0 找不到对象，9 个进程 `rc=0`。
- 构建补丁：仅 `/tmp/opencode/uelib_112` 的 `UEnumDecompiler.FormatNames()` 增加 `if (Names == null) return string.Empty;`——否则 `PLGame.ACTION_SetGameStatePL` 等含未反序列化 `UEnum` 的类会 `NullReferenceException` 中断整批 stdin。2 处补丁均不在 `game/` 或工程内。

### 3.2 UELib 诊断与骨架退化计数

| 指标 | 计数 | 说明 |
|---|---:|---|
| UELib stdout / stderr 诊断 | **437 / 447** | stdout `Couldn't acquire array type for property tag` 437 行（与类骨架 `/* Array type was not detected. */` 434 处 + 2 处函数名内/截断等形式对账）；stderr `PropertyTag value size error` 435 行 + `PLPawns.CashierDialogPawn` 尾部 `DeserializationException` 堆栈 12 行 = 447 行（逐包分项见下表）。 |
| 类骨架 `/* Array type was not detected. */` | **434**（200/467 类文件） | 典型如 `PLBase.PLBaseGameInfo.DynamicMainMenuURL`、`PLGame.PLGameInfo.Days/LoadoutDays`。 |
| 空 `function ();` 构造声明 | **201**（类骨架中） | UELib 的空构造函数桩。 |
| `__NFUN_*` 混淆调用宏 | **10,870**（225/259 函数文件） | 不可直接当具名 UnrealScript 运算符。 |
| `@NULL` 占位类型 | **615** | 典型 `local @NULL Player;`。 |
| `goto` 语句行 | **207** | 非结构化控制流遗留。 |

逐包 UELib stdout `Couldn't acquire array type` / stderr `PropertyTag value size error` / 其它 stderr 行：PLBase 5/5/0、PLFX 42/42/0、`(name_conflict)_PLGame` 28/28/0、PLGame 32/32/0、PLInventory 26/26/0、PLPawns 296/294/12、PLShell 5/5/0、RevSkr01 3/3/0、RevSkr02 0/0/0；合计 **437 / 435 / 12（= 447 stderr 行）**。类骨架中的 434 处 `/* Array type was not detected. */` 少于 stdout 437 行，差 3 行为函数体分组文件或被截断行中的同类提示。

### 3.3 usagi lint：逐包与联合（符号表实锤）

命令：`usagi lint --no-config --color never --statistics <dir>`（退出码 1 因仍有 error）。逐包求和与对 `code/pl/skeletons/` 联合跑完全一致：**462 error + 264 warning**；全部 error 为 `syntax`，全部 warning 为 `parse`（UTF-8 长破折号 `—` 的 UCC 编码提示）。联合输出 `project: 0 classes`，并报 28 条“class declared twice in one package/aren't used”跨包重名提示（如 `(name_conflict)_PLGame` 与 `PLGame` 的 28 个同名类、`PLFX` 与 `PLInventory` 的 `RevolverMuzzleSmoke`）——这正是两包不能并列进同一 UCC 包命名空间的直接证据。

| 包 | error（全 syntax） | warning（全 parse） | 主要错误形态 |
|---|---:|---:|---|
| PLBase | 14 | 4 | 7× `function ();` + 7× 顶层函数文件 |
| PLFX | 44 | 51 | 同上形态（函数分组文件顶层语句 + 空构造声明） |
| PLInventory | 64 | 73 | 同上 |
| PLPawns | 187 | 104 | 同上 |
| PLGame | 54 | 8 | 同上（含 `PLGameInfo` 内 `state C4BrokenState {}`、`__NFUN_*`） |
| PLShell | 36 | 2 | 同上 |
| (name_conflict)_PLGame | 41 | 8 | 同上（含内部包名冲突） |
| RevSkr01 | 14 | 2 | 同上 |
| RevSkr02 | 8 | 12 | 同上 |
| **合计** | **462** | **264** | 462 = 259 `expected class_declaration or program_statement_pre` + 201 `expected type_, ... function_name` + 2 `expected unqualified_identifier` |

**按既往规矩可规范化/不可清分级**：
1. **真错误（UELib 反编译器语义缺失，不可仅靠语法规范化清零）**：`__NFUN_*` 运算符、`@NULL` 局部类型、`goto`、未知数组默认值（`/* Array type was not detected. */`）、缺少函数参数表（如 `function TakeDamage()` 无 `int Damage, ...` 声明而函数体有 `local int Damage;`）、以及 UELib 将函数体按类分组输出导致类骨架外出现顶层 `function ...()`。**462 条 error 中除 201 条空构造声明外，其余 261 条均属此类**；没有任何一条可通过既往“`ignore[C0xx]` 抑制”或“`switch` 加括号/字面量规范化”的等价手段清零。
2. **可等价规范化但本步未改**：201 处 `function ();` 空构造声明可直接删除（UELib 构造桩，删后不影响语义），能消掉 201 条 `error[syntax]: expected type_, ... function_name`。**但**由于剩余 261 条无法清零，且骨架不能进编译线，本步保持 UELib 原始输出不变以保留 100% 可追溯性；未声称 lint 清零。
3. **UTF-8 编码 warning 264 条**：由骨架首行 `—`（长破折号）触发，改用 ASCII 描述即可消除；不影响骨架语义判定。

**联合 lint（单独报，不并入 43 包树）**：`code/pl/logs/lint_skeletons.txt` 保存联合输出；9 包骨架整体 **462 error / 264 warning / 0 classes parsed**。已封存 `rebuild/` 43 包/2331 `.uc` 树未受污染，其 `lint error=0` 结论不变。

---

## 4. 判定：完整度、仍缺什么、与编译线的关系

### 4.1 覆盖率（双口径并列，按数据库口径对账）

| 口径 | 分子 / 分母 | 覆盖率 | 说明 |
|---|---:|---:|---|
| **文件口径**：`.u` 文件已全导出 | **50 / 50** | **100%** | 主游戏 41 + DLC 9 个 `.u` 文件（**含冲突快照 `(name_conflict)_PLGame.u`**），骨架覆盖数据库 2777/2777 类行、18965/18965 函数行 |
| **实际加载口径**：不同代码包 | **49 / 49** | **100%** | 主游戏 41 + DLC 8 个实际加载包（**PLGame 双 payload 只算 452,851 B 的 `PLGame.u`**，排除 328,643 B 冲突快照），对应数据库 **2749/2777 类行、18794/18965 函数行**（与文件口径之差 28 类 / 171 函数来自排除冲突快照 `(name_conflict)_PLGame.u`，其 28 个类名与 `PLGame` 重复、并非独立代码包；不同类名仍为 2742） |
| 数据库 `classes` 行（文件口径） | 2777 / 2777 | **100%** | 本步 9 包 467 行 + 主游戏 41 包 2310 行；`2,777` 为题述基线 |
| 不同类名（去重） | 2742 个不同类名 | — | 2777 行减去 35 个 TWP 等跨包重名/PLGame 双包同名；`(name_conflict)_PLGame` 28 类与 `PLGame` 28 类同名，故双口径去重类名均为 2742 |
| 数据库 `functions` 行（PL 9 包，文件口径） | 2370 / 2370 | **100%** | 与 UELib 1.12.0 导出及既有 `decompiled_functions/` 2370 文件三方一致；实际加载口径为 2199/2199（2370−171） |
| 可编译 `.uc` 源码（rebuild 树） | 43 包 / 2331 `.uc` | **未变** | 本 9 包仅骨架，未并入 rebuild 树 |
| UCC 编译通过 | 0 / 9（未编译） | **0%（未验证）** | 本步不启动游戏、不运行 UCC；骨架不可编译 |

### 4.2 仍缺什么

1. **可编译 PL 源码**：本 9 包仅有 UELib 骨架，需先恢复 `__NFUN_*` 对应原生运算符、参数表、类型与数组默认值（依赖 UCC 反编译或进一步字节码/原生符号表工程）；当前 462 lint error 未清。
2. **native 声明**：UELib 输出与数据库均给出 PL 9 包 **0 条 `native` 声明**；如后续 UCC 发现隐含 native 需另核。
3. **`(name_conflict)_PLGame.u` 运行时角色**：静态已定性为旧快照、实际加载 `PLGame.u`，但引擎是否在某些路径读取旧文件**未验证**（不启动游戏）。
4. **跨包同名类的 UCC 解析优先级**：`(name_conflict)_PLGame` 与 `PLGame` 28 类同名，以及 `PLFX`/`PLInventory` 的 `RevolverMuzzleSmoke` 同名，联合 lint 报 28 条“declared twice / isn't used”，未运行 UCC 验证真实冲突消解。
5. **资源包**：`217` 条未解析导入（`.utx/.ukx/.uax/.fuk` 等）不在本步；`PLFXSkins.utx` 等资源文件本体未反编译。
6. **跨包同名类合并策略**：`(name_conflict)_PLGame` 与 `PLGame` 28 类同名、`PLFX`/`PLInventory` `RevolverMuzzleSmoke` 同名，必须选包隔离或重命名，不能直接平铺。

### 4.3 与编译线的关系（如实写）

- **仍未编译**：本步未运行 `ucc`/`make`/`PostED`，不启动游戏；rebuild 树维持 43 包/2331 `.uc` 与 `lint error=0` 的既有状态。
- `code/pl/skeletons/` 与 `rebuild/` 物理隔离，不会破坏已封存 43 包树的 lint/编译基线；联合 lint 只作为 9 包骨架质量读数单独报告。
- 未来若要把 PL 源码并入编译线，需先以 `PLGame.u`（非 `(name_conflict)_PLGame.u`）为准完成骨架→可编译源码转换并逐个消除 462 error，且要处理跨包同名类。

---

## 5. 仍断链与未验证项（范围与方法）

| 项 | 状态 | 范围 / 方法 / 缺口 |
|---|---|---|
| 游戏运行时实际加载的 PLGame payload | **未验证** | 静态以 `Default.ini:34`、`PLGame.int:2`、`WorkshopInfoDLC.int:2-3`、`DefUser.ini:3`、`PLShell.u`/`PLGame.u` 导入表闭合定性为 452,851 B `PLGame.u`；未启动 `paradiselost-bin`，未用 gdb 观察 `appFindPackageFile`/`ULinkerLoad` 实际路径。 |
| UELib 1.12.0 `Couldn't acquire array type` 437 行 / 骨架 434 处 | 部分实锤 | stdout 437 行对应 stderr 435 行 `PropertyTag value size error` + 12 行 `PLPawns` 异常堆栈；类骨架中保留 434 处 `/* Array type was not detected. */`（差 3 行为函数分组/截断行提示）；根因是 UELib 未从负 Import 索引解析某类 `ArrayProperty.Inner`（如 `DynamicMainMenuURL`、`Days`、`Skins`、`Emitters`），未逐条恢复真实元素类型。 |
| `PLPawns.CashierDialogPawn` 反序列化尾错 | 未验证 | UELib stderr 报 `Trailing data` + `PropertyTag value deserialization error for 'DudeHasNoItemsResponses'`；该类骨架仍生成，但 `defaultproperties` 可能不完整。 |
| UELib 输出至可编译源码转换 | 未做 | 10,870 `__NFUN_*` / 615 `@NULL` / 207 `goto` / 434 数组类型缺失 / 201 空构造声明未在 UELib 层解析；未运行 UCC；`.
| 资源包与地图包 | 不在本步 | 217 条未解析导入对应 `.utx/.ukx/.uax` 等资源文件，未反编译、未校验内容。 |

---

## 6. CSV 自检结果（脚本实跑）

| CSV | 表头字段 | 数据行 | 字段数≠表头 | BOM | `\"` 反斜杠转义 | 分项和校验 |
|---|---:|---:|---:|---|---|---|
| `code/pl_package_inventory.csv` | 23 | **9** | 0 | 无 | 0 | 类 `11+69+99+180+35+20+28+9+16=467` ✔；函数 `31+78+211+1537+235+86+171+15+6=2370` ✔；lint `462/264` ✔；files `726` ✔；逐包 `parent_closure_count` 三元组 A/B/C（含自身去重祖先类名数 / 排除自身包同名后的去重外部祖先类名数 / 外部祖先代码包数）按 `class_inheritance.parent_class_id` 传递闭包逐行复算 9/9 一致，A−自有类数=B 9/9 成立，B 与 `parent_closure_external_packages` 明细按包和 9/9 一致 ✔；9 行 `package_guid` 全部与 `.u` 包头 UELib 写法一致且 9/9 唯一 ✔ |
| `code/pl_class_inventory.csv` | 10 | **467** | 0 | 无 | 0 | 逐包类数 11/69/99/180/35/20/28/9/16，和 467 ✔；逐类函数导出数和 2370 ✔；467 个 `skeleton_file` 路径全部存在 ✔ |

两份 CSV 均为 UTF-8/LF、无 BOM、含逗号字段已加双引号；`evidence_level` 全部为允许四种之一。自检脚本 `/tmp/opencode/verify_pl_revision2.py` 在交付前实跑通过（同时校验 `class_inventory` 中每类对应的 `skeleton_file` 均存在于 `code/pl/skeletons/`）。

### 6.1 口径返修前后对照（历史 + 本次②小返修）

**②小返修（2026-12-25，本次）**：

| 返修项 | 改前（`e1835ac0`） | 改后（本次） |
|---|---|---|
| 外部祖先包并集数 | 文件口径写 22（为冲突快照补 `PLGame(3)` 得出，无 `parent_class_id` DB 支持） | 按 DB `class_inheritance.parent_class_id` 复算：**文件口径（9 `.u`）与实际加载口径（8 DLC 包）并列均为 21**（20 主游戏包 + `PLBase`）；`(name_conflict)_PLGame` C=10（不含 `PLGame`） |
| 「不含自身」定义 | `parent_closure_count` 第二项恒为「含自身−1」（如 PLBase `30`），无实际含义；`(name_conflict)_PLGame` 写 `70 / 69 / 11` | 改为有意义三元组 **A 含自身去重祖先类名数 / B 排除自身包同名后的去重外部祖先类名数 / C 外部祖先代码包数**：PLBase `31 / 20 / 8`，`(name_conflict)_PLGame` `70 / 42 / 10`（同名 3 类 `PLStatsScreen/PLMapScreen/PLHud` 去重注明：`70=28+42` 而非 `28+45`）；9 包 B=20/36/51/83/45/21/42/12/7（和 317），C=8/9/8/15/10/4/10/7/4（和 75） |
| 报告头 HEAD 行 | 仍写第 2 步 `7bdd427b` | 更新为当前返修基线 `e1835ac0eaa8bfba3e5ac26d5b88c76340dc61a7`（2026-12-25 实查） |
| §1.1「50 包」 | 未标口径 | 标明 **文件口径 50 个 `.u` 包**（实际加载口径 49 个不同包，见 §4.1） |

**前次口径返修（2026-12-24，`e1835ac0`）**：

| 返修项 | 改前 | 改后 |
|---|---|---|
| 覆盖率口径 | 报告仅写 `50/50`（把冲突快照 `(name_conflict)_PLGame.u` 计作第 9 个 DLC 包） | 双口径并列：**文件口径 50/50 个 `.u` 文件已全导出**（含快照，数据库 2777/2777 类行、18965/18965 函数行）；**实际加载口径 49/49 个不同包**（主游戏 41 + DLC 8，PLGame 双 payload 只加载 452,851 B 版，数据库 2749/2777 类行、18794/18965 函数行）；全文 TL;DR、§1、§4.1 统一 |
| 父类闭包数（前次返修，本次已再修订） | CSV `parent_closure_count` 把外部数重复写成含自身（如 PLBase `20(incl self)+20(external)`），报告逐包表 `21 / 20 / 8` 与 CSV 不一致 | 前次改为 `31(incl self)+30(excl self)+8(...)`、并集 22；**本次②小返修改回按 `parent_class_id` 的 21，并把「不含自身」改为去重外部祖先类名数 B=20**（见上表） |
| PLGame 双包 GUID | 报告 §2.1 写 UELib 逐 4 字节逆序写法（`3E7D40B949F5872DF3822F818FEC0F3F` / `0CF5F0CE449FB538E19E01A0D676A120`），CSV `package_guid` 写文件原始 16 字节连续写法（`B9407D3E...` / `CEF0F50C...`），两处不一致 | 全报告与 CSV `package_guid` **统一为 UELib `Guid.ToString` 写法**（包头偏移 `0x24` 起每 4 字节小端读 uint32 后大端 hex 顺次拼接）：`(name_conflict)_PLGame` `3E7D40B949F5872DF3822F818FEC0F3F`、`PLGame` `0CF5F0CE449FB538E19E01A0D676A120`，并在 §2.1 注明字节序及原始连续 hex 对照 |

骨架 `code/pl/skeletons/`（726 文件）与封存证据未改动；仅 `code/CODE_PL_PACKAGES_REPORT.md` 与 `code/pl_package_inventory.csv` 两文件有 diff。
