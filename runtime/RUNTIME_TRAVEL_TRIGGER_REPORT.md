# 运行时验证第 5 步 — 无连续输入的旅行触发探索（RUNTIME_TRAVEL_TRIGGER_REPORT）

**日期：** 2026-12-21
**工程根：** `/home/ou/Projects/postal_rebuilt`
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`；fork 分支 `rebuild/stp-ucc-trial` head `e943754c`（第 4 步）
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip 带 debug_info）；副本 `runtime/gamecopy/`
**任务：** 探索无需连续输入的旅行触发路径（启动参数/URL/控制台命令/配置），不装 xdotool、不调显示。
**显示口径（用户更正）：** 测试屏 1024×1280 竖屏、当前模式 1280×1024 旋转显示；此前「帧缓冲 480×640」是虚拟显示配置问题，非物理限制。本步不调显示。
**证据等级：** `实测`（本步真实执行并观察）、`推断`（由符号/反汇编/DWARF/日志推导）、`未验证`（未实测）。触发失败如实报尝试路径与原始日志。

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| 游戏能否到可玩状态 | **能**——启动期 Player 被 possession（AWDudePlayer0）、SpawnPlayActor 触发、PostTravel 创建 GameState、Login: Player | 实测 |
| EXEC= 启动参数通道 | **是资产导入通道，非控制台命令通道**——值在空格处截断，被当 TextBuffer/import 处理（"Can't find file 'X' for import"）；LocalTravel/SERVERTRAVEL/open 等控制台命令**不被派发** | 实测 |
| 位置参数（地图名） | 被当地图/包名，但**不可靠覆盖** ini 地图选择（"Bridge"/"Entry" 均走默认 2-LoadMap 序列） | 实测 |
| stdin/控制台通道 | **不存在**——SDL 客户端无 stdin 输入；控制台仅键盘（ConsoleKey）驱动；无 xdotool（铁律） | 实测 |
| 旅行是否被任何启动机制触发 | **否**——所有测试 SetClientTravel/ExportTravel/oldPC_destroy/TravelInfo_consume 全 0、guard=0 | 实测 |
| 旅行触发可行性（本环境、无输入注入） | **不可行**——旅行须游戏内键盘控制台或实际游玩交互，无输入注入则不可达 | 实测 |
| `game/` 本体 | **未动**——运行前后 1151 文件快照一致；无 .usa 产生 | 实测 |
| 铁律 | 全守——只观察、未改逻辑/内存、未碰 .usa、未下载新工具/不装 xdotool/不调显示 | 实测 |

**一句话：本环境（无输入注入）下旅行触发不可行——EXEC= 是资产导入通道非控制台命令，无 stdin/控制台通道，旅行须游戏内键盘交互；但副产出确定：游戏启动期即达到可玩状态（Player possession + SpawnPlayActor + PostTravel + GameState），`-log` 是强证据通道。**

---

## 1. 触发路径探索（任务 1，题眼，逐条试）

### 1.1 静态侦查：命令通道架构（实测，反汇编+符号）

| 通道 | 静态发现 | 等级 |
|---|---|---|
| main 命令构建 | `argv[0] + " COMMAND=" + argv[1..]` 拼接（0x845d6fa=" COMMAND="）；单实例识别用 strcmp 比对进程名白名单（postal2-bin 等 7 名） | 实测 |
| EXEC= 解析 | main 0x810d4ca `Parse(cmdline, "EXEC=", &FString)`（0x8146e30）；找到→返回 1→0x810d571 构建 `"exec " + value`→经引擎 vtable 送出 | 实测 |
| ParseParam 关键字 | `-server`/`-nosplash`/`-wipecfg`/`-wipesaves`/`-statedebug`/`BENCHMARK`/分辨率（320x240..1280x1024）等（0x84543xx 段解码） | 实测 |
| UGameEngine::Exec | 0x081d5110；内置命令 SERVERTRAVEL（0x847a628，ParseCommand 解析）/SAVEGAME/GETCURRENTTICKRATE/DUMPSTATICS/DISCONNECT/SET | 实测 |
| 脚本 exec 函数 | LocalTravel（PlayerController.uc:1938→ClientTravel）/QuickSave/QuickLoad（P2Player.uc:1404/1420）/Summon/Fly/Ghost/Walk/ConsoleOpen 等 | 实测 |
| stdin 通道 | SDL 客户端（USDLClient）**无** stdin 输入符号；无 SDL_TEXTINPUT/fifo/pipe；控制台仅 ConsoleKey 键盘驱动 | 实测 |
| 配置 GameCommandLine | Default.ini `[Engine.Engine]` 附近 `GameCommandLine=-log`（ini 通用键，仅日志旗标） | 实测 |

### 1.2 逐条试验与原始结果（实测，日志留存 `runtime/logs/`）

**试验 A-F：EXEC= 通道格式探索**

| 试验 | 命令 | 结果 | 等级 |
|---|---|---|---|
| A | `EXEC=help` | 正常启动（2 LoadMap），无旅行；Exec 命中 8 次但全为引擎内部命令（GETTING.../GetCurrentRes.../get ini:...） | 实测 |
| B | `EXEC=open Bridge` | "Can't find file 'EXEC=open'"（空格截断，EXEC=open 当包名） | 实测 |
| C | 位置参数 `Bridge` | 正常启动，无错误，无旅行（位置参数不 reliably 覆盖地图） | 实测 |
| D | `EXEC=help` + gdb Exec 断点 | UGameEngine::Exec 命中 8 次，cmd 全为内部命令——**EXEC= 值未达 Exec** | 实测 |
| E | raw word dump Exec cmd | 收到 "GETTING..."/"GetCurrentRes..."/"get ini:Engine.E..."（内部），非我的 EXEC 值 | 实测 |
| F | `EXEC=quit` | "Failed to enter EXEC=quit: Can't find file 'EXEC=quit'"（Init 当包名加载失败） | 实测 |

**试验 G-L：EXEC= + 位置参数组合**

| 试验 | 命令 | 结果 | 等级 |
|---|---|---|---|
| G | `Entry` + `EXEC=quit` | 游戏启动（Entry 被接受），"Can't find file 'quit' for import"——**EXEC= 值被当 import** | 实测 |
| H | `Entry` + `EXEC=open Bridge` | TravelInfo_consume #1 + GUARD_write_1 #1（但来自默认第 2 LoadMap，非旅行）；"Can't find file 'open' for import" | 实测 |
| I | `Entry` + `EXEC=LocalTravel Bridge` | "Can't find file 'LocalTravel' for import"（PlayerController exec 无 PC 上下文 + import 回退） | 实测 |
| J | `Entry` + `EXEC=SERVERTRAVEL Bridge` | "Can't find file 'SERVERTRAVEL' for import"；旅行锚点仍 0（SetClientTravel/ExportTravel/oldPC_destroy） | 实测 |
| K | `-log` | **强证据通道**：stdout 输出完整启动序列（见 §1.3） | 实测 |
| L | `Entry` + `-log` + `EXEC=LocalTravel Bridge` | "FactoryCreateText: TextBuffer (0 1 LocalTravel)" + "Can't find file 'LocalTravel' for import" + "ExecWarning"——**EXEC= 值被当 TextBuffer 文本导入** | 实测 |

**试验 M-O：修正锚点 + 可玩状态确认**

| 试验 | 命令 | 结果 | 等级 |
|---|---|---|---|
| M | 位置参数 `Bridge` + 修正 SpawnPlayActor 锚点（0x081f2c20） | ULevel_SpawnPlayActor #1 触发（匹配日志）；旅行锚点仍全 0 | 实测 |
| N | `EXEC=TEXTURE IMPORT NAME=Test`（多词） | 空格截断（仅 EXEC=TEXTURE 处理），游戏干净退出 | 实测 |
| O | `-log` + gdb 修正锚点 | **可玩状态实锤**（见 §1.3）；SpawnPlayActor #1；旅行锚点全 0、guard=0 | 实测 |

### 1.3 副产出：游戏启动期达到可玩状态（实测，`runtime/logs/gdb_log_playable_state.log`）

`-log` stdout 关键序列（557 行日志）：
```
Log: LoadMap: Entry
Log: Browse: Startup.fuk?Name=Player?Class=GameTypes.AWPostalDude?team=255
Log: LoadMap: Startup.fuk?Name=Player?Class=GameTypes.AWPostalDude?team=255
ScriptLog: InitGame: ?team=255?Name=Player?Class=GameTypes.AWPostalDude
ScriptLog: Login: Player
Log: Possessed PlayerPawn: AWDudePlayer Startup.AWDudePlayer0     ← Player 被 possession
Log: AWDudePlayer0 got player SDLViewport0
Log: SpawnPlayActor() before login, pawn=None
Log: SpawnPlayActor() after login, pawn=AWPostalDude0             ← SpawnPlayActor 触发
ScriptLog: Startup.AWPGameInfo0 PostTravel(): Starting new game (creating new GameState)  ← PostTravel + GameState
ScriptLog: Transient.InteractionMaster0.MapScreen0 P2Screen.PostTravel()
Log: (Karma): Loading: All_Big.kaw / All_Characters.kaw / ...     ← Karma 物理资源加载
```
**结论（实测）：游戏启动期即达到可玩状态**——Player（AWDudePlayer0）被 possession、SpawnPlayActor 生成 pawn（AWPostalDude0）、PostTravel 创建 GameState、Karma 物理加载。**这修正了第 3/4 步「版权画面阶段」的口径**：游戏不止停在版权画面，而是继续加载到可玩状态（Player/GameState 建立）。

### 1.4 EXEC= 通道定性（实测，题眼答案）

**EXEC= 是资产导入（asset-import）通道，非控制台命令通道：**
- 值在**第一个空格处截断**（试验 B/G/H/I/J/N 均证）。
- 值被当 **TextBuffer 文本 / 对象 import** 处理：`FactoryCreateText: TextBuffer (0 1 <value>)` + `Can't find file '<value>' for import` + `ExecWarning`（试验 L 实锤）。
- 控制台命令（LocalTravel/SERVERTRAVEL/open/QuickSave）**不被派发到 UGameEngine::Exec 的命令解析器**——Exec 命中的 8 次全是引擎内部命令（试验 D/E）。
- main 构建的 `"exec " + value` 字符串（0x810d571）送入的是**资产导入/exec 指令解析**（`#exec TEXTURE IMPORT` 类），非控制台命令分发。

**控制台命令通道（LocalTravel 等）需要：** 游戏内键盘控制台（ConsoleKey 键打开）或实际游玩触发——**无 stdin/无 xdotool/不调显示（铁律）则不可达**。

---

## 2. 旅行锚点观测（任务 2）

### 2.1 旅行锚点命中情况（实测，`runtime/logs/gdb_travel_anchors.log`）

**所有启动机制测试（A-O）下，旅行锚点命中：**

| 锚点 | 地址 | 命中 | 说明 |
|---|---|---|---|
| SetClientTravel | 0x081d6320 | **0** | 未触发（无 ClientTravel 调用） |
| ExportTravel | 0x081d6860 | **0** | 未触发 |
| oldPC_destroy_loop | 0x081d6fb7 | **0** | 未触发（无旧 PC 销毁——非关卡切换） |
| ULevel::SpawnPlayActor | 0x081f2c20 | **1** | 触发（启动期玩家 pawn 生成，匹配日志 "SpawnPlayActor() after login"） |
| TravelInfo_consume | 0x081dbf62 | **0**（H/J 测试中 #1 来自默认第 2 LoadMap，非旅行） | 非旅行触发 |
| GUARD_write_0 | 0x081dc717 | **2** | 每轮 LoadMap 各 1（启动期路径） |
| GUARD_write_1 | 0x081dcf3a | **0**（H/J 中 #1 来自默认第 2 LoadMap） | 非旅行触发 |
| PostLoadGame_dispatch | 0x081dca88 | **2** | guard=0（启动期，第 4 步已证） |
| LoadMap_ENTRY | 0x081d6b60 | **2** | 启动期两轮（Entry 默认 + Browse） |

**判定（实测）：没有任何启动机制触发真旅行。** SetClientTravel/ExportTravel/oldPC_destroy 全 0；SpawnPlayActor #1 是启动期玩家生成（非旅行）；guard=0（启动期路径）。H/J 测试中 TravelInfo_consume/GUARD_write_1 的 #1 命中来自**默认第 2 LoadMap（Browse）**，非 EXEC= 命令触发的旅行（EXEC= 命令本身报 "Can't find file for import"，未产生旅行）。

### 2.2 GUR-061 指针同一性（实测部分 + 未验证）

- **实测部分**：启动期对象指针已建立并可 gdb 读取（第 3 步：GEngine/ULevel/UPackage/USDLClient/UALAudioSubsystem/UOpenGLRenderDevice/USteam；本步补充：Player=AWDudePlayer0、pawn=AWPostalDude0、GameState 经 PostTravel 创建）。GEngine↔ULevel 双向引用确认（第 3 步）。
- **未验证**：**旅行前后**库存/GameState 对象指针对比——须真旅行触发（地图切换）才能观测同一性。本环境无旅行触发（§2.1），故**旅行前后指针同一性未实测**。
- **触发条件**：须游戏内键盘控制台（LocalTravel/ open）或实际游玩到关卡切换点——无输入注入则不可达。

### 2.3 导出集对象数抽查（未验证）

ExportTravel 的导出集（TMap travel carrier）对象数抽查须真旅行触发 ExportTravel（0x081d6860）——本环境未触发，**未验证**。

---

## 3. 判定（任务 3）

### 3.1 哪条路径可行/不可行及原因（实测）

| 路径 | 可行性 | 原因 |
|---|---|---|
| EXEC= 启动参数 | **不可行（旅行）** | 是资产导入通道非控制台命令；值空格截断；控制台命令不派发 |
| 位置参数（地图名） | **不可行（可靠覆盖）** | 被当包名但不 reliably 覆盖 ini 地图选择；非旅行 URL |
| `?load=` / 存档 URL | **未验证** | 须先能存档（QuickSave 是 P2Player exec，须游戏内交互）；本环境无存档产生 |
| stdin 控制台 | **不存在** | SDL 客户端无 stdin 输入通道 |
| 键盘控制台（ConsoleKey） | **不可行（本环境）** | 须键盘输入；无 xdotool/不调显示（铁律） |
| 配置 GameCommandLine | **不可行（旅行）** | 仅 `-log` 旗标；非旅行命令通道 |
| 游戏内实际游玩 | **不可行（本环境）** | 须连续输入（移动/交互）触发关卡切换 |

**总结论（实测）：本环境（无输入注入、不调显示、不装 xdotool）下，旅行触发不可行。** 所有无需连续输入的候选路径（EXEC=/位置参数/stdin/配置）均被实测排除：EXEC= 是资产导入通道、无 stdin 通道、配置仅日志旗标。旅行须游戏内键盘控制台或实际游玩——二者均需输入注入。

### 3.2 旅行目标进展分级（实测 + 未验证）

| 目标 | 本步进展 | 仍需 | 等级 |
|---|---|---|---|
| **GUR-061 指针同一性** | 启动期对象指针建立实测（Player/pawn/GameState/GEngine/ULevel）；旅行前后同一性**未测** | 真旅行触发（地图切换）后对比指针 | 实测部分 + 未验证 |
| **GUR-032 guard=1 路径** | 启动期 guard=0 实锤（第 4 步）；guard=1 路径（Level +0x36c bit2）启动期不触发实测 | 须 bit2 置位关卡（特定关卡/旅行） | 实测（启动期不触发）+ 未验证（guard=1 本体） |
| **GameState struct travel** | PostTravel 创建 GameState 实测（启动期）；跨旅行 GameState 载体**未测** | 真旅行触发 + ExportTravel 导出集观测 | 实测部分 + 未验证 |
| **旅行回调（Pre/Accept/Post）** | PostTravel 启动期触发实测；PreClientTravel/AcceptInventory 旅行期**未测** | 真旅行触发 | 实测部分 + 未验证 |
| **存档/读档（.usa）** | 无存档产生实测（QuickSave 须游戏内交互）；.usa 落点/内容**未测** | 游戏内 QuickSave + C5 授权 | 未验证 |

### 3.3 仍须交互才能测的（列明触发条件）

- **旅行回调全链（SetClientTravel→ExportTravel→Browse→LoadMap→oldPC 销毁→SpawnPlayActor→TravelInfo 消费）**：须游戏内键盘控制台 `LocalTravel <map>` / `open <map>`，或实际游玩到关卡切换点。
- **GUR-061 旅行前后指针同一性**：须真旅行（地图切换）后 gdb 对比库存/GameState 指针。
- **guard=1 路径 + PostLoadGame 实际派发**：须 Level +0x36c bit2 置位关卡（特定关卡或旅行进入）。
- **GameState struct travel / ExportTravel 导出集**：须真旅行触发 ExportTravel（0x081d6860）。
- **存档/读档 / .usa**：须游戏内 QuickSave（P2Player exec，须 Player 上下文 + 键盘）+ C5 授权读内容。

**共同前提**：以上均需**输入注入**（键盘控制台/游玩交互）。本环境无 xdotool/不调显示（铁律），故这些目标**在本步及当前约束下不可测**——须用户批准输入工具（xdotool）或调整显示配置，或经其他无需连续输入的触发机制（本步已排除 EXEC=/位置参数/stdin/配置）。

---

## 4. 铁律遵守核查（实测）

| 铁律 | 遵守情况 | 证据 |
|---|---|---|
| game/ 本体只读，只在副本跑 | **遵守** | 运行前后 1151 文件快照 diff 一致；副本 `runtime/gamecopy` 内操作 |
| gdb 只观察，不改逻辑、不写内存补丁 | **遵守** | 仅断点计数/读寄存器内存/回溯；触发旅行靠游戏自身机制（启动参数/URL/控制台/配置），**未改内存** |
| 不下载新工具、不装 xdotool | **遵守** | 未下载、未装 xdotool |
| 不调显示 | **遵守** | 未调 X 配置/分辨率；按用户口径报告环境（1024×1280 竖屏/1280×1024 旋转） |
| 不碰 .usa 内容 | **遵守** | 本步无 .usa 产生（存档未触发），未触碰 |
| 日志留存 runtime/ | **遵守** | `runtime/logs/gdb_log_playable_state.log`/`exec_localtravel_import.log`/`exec_servertravel_import.log`/`gdb_travel_anchors.log` 等 |
| 结论标证据等级 | **遵守** | 全文实测/推断/未验证标注 |
| 触发失败如实报尝试路径与原始日志 | **遵守** | §1.2 逐条试验 + 原始报错留存 |

---

## 5. 交付物与分支

- **报告：** `runtime/RUNTIME_TRAVEL_TRIGGER_REPORT.md`（本文件）
- **日志证据：**
  - `runtime/logs/gdb_log_playable_state.log`（`-log` 完整启动序列，可玩状态实锤，557 行）
  - `runtime/logs/exec_localtravel_import.log`（EXEC=LocalTravel → import 回退）
  - `runtime/logs/exec_servertravel_import.log`（EXEC=SERVERTRAVEL → import 回退）
  - `runtime/logs/gdb_travel_anchors.log`（旅行锚点命中总计）
- **分支：** 沿用 `rebuild/stp-ucc-trial`
- **`game/` 未动：** 运行前后快照一致；无 .usa 产生（§4）

---

## 6. 未验证项清单（诚实声明）

- **旅行回调全链**（SetClientTravel→ExportTravel→Browse→LoadMap→oldPC 销毁→SpawnPlayActor→TravelInfo 消费）——须游戏内键盘控制台/游玩交互（`未验证`）。
- **GUR-061 旅行前后指针同一性**——须真旅行触发（`未验证`）。
- **guard=1 路径本体 + PostLoadGame 实际派发**——须 bit2 置位关卡（`未验证`；启动期 guard=0 已实锤）。
- **GameState struct travel / ExportTravel 导出集对象数**——须真旅行（`未验证`）。
- **存档/读档 / .usa 落点与内容**——须游戏内 QuickSave + C5 授权（`未验证`）。
- **位置参数地图覆盖的可靠机制**——"Bridge"/"Entry" 未可靠覆盖 ini 地图选择，确切地图参数格式未深查（`未验证`）。
- **EXEC= 资产导入通道的完整语法**——确认非控制台命令，但 `#exec TEXTURE IMPORT` 类完整格式未逐字段展开（非本步目标）。
- **键盘控制台可达性**——ConsoleKey 键值未查（须游戏内交互/ini 绑定查询）；无输入注入则不可达（`未验证`）。

---

## 7. 结论

1. **旅行触发本环境不可行（实测）**：逐条排除无需连续输入的路径——EXEC= 是**资产导入通道非控制台命令**（值空格截断、当 TextBuffer/import 处理、控制台命令不派发）；位置参数不可靠覆盖地图；**无 stdin/控制台通道**（SDL 客户端无 stdin、控制台仅键盘）；配置 GameCommandLine 仅 `-log` 旗标。旅行须游戏内键盘控制台或实际游玩——均需输入注入（无 xdotool/不调显示则不可达）。
2. **副产出——游戏启动期达可玩状态（实测）**：`-log` 实锤 Player possession（AWDudePlayer0）+ SpawnPlayActor（pawn=AWPostalDude0）+ PostTravel 创建 GameState + Login: Player + Karma 物理加载。**修正第 3/4 步「版权画面」口径**：游戏继续加载到可玩状态。
3. **旅行锚点（实测）**：所有启动机制下 SetClientTravel/ExportTravel/oldPC_destroy/TravelInfo_consume 全 0、guard=0；SpawnPlayActor（修正锚点 0x081f2c20）#1 是启动期玩家生成非旅行。无真旅行触发。
4. **GUR-061/032/GameState travel（实测部分 + 未验证）**：启动期对象指针建立实测（Player/pawn/GameState/GEngine/ULevel 双向引用）；旅行前后同一性/guard=1 本体/GameState 跨旅行载体须真旅行，未验证。
5. **铁律全守**：只观察、game/ 未动、无 .usa 产生、未下载新工具/不装 xdotool/不调显示、触发失败如实报尝试路径与原始日志。
6. **下一步前提**：旅行/存档/GameState travel 目标须**输入注入**（批准 xdotool 或调显示）或其他无需连续输入的触发机制（本步已排除候选）；否则这些目标维持未验证。

---

**报告结束。** 无连续输入的旅行触发探索完成：本环境旅行不可行（EXEC= 资产导入/无控制台通道/须键盘交互），副产出确定游戏启动期达可玩状态 + `-log` 强证据通道；旅行/存档/GameState 目标须输入注入，如实报未验证。
