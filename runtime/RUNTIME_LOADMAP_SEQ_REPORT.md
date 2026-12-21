# 运行时验证第 4 步 — LoadMap 锚点测序（RUNTIME_LOADMAP_SEQ_REPORT）

**日期：** 2026-12-21
**工程根：** `/home/ou/Projects/postal_rebuilt`
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`；fork 分支 `rebuild/stp-ucc-trial` head `9557796d`（第 3 步）
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip 带 debug_info）；副本 `runtime/gamecopy/`
**未闭问题（T20-14 静态断链）：** LoadMap 内 BeginPlay 4 循环与 PostLoadGame 派发（0x81dca88，guard `[ebp-0x48bc]`）的控制流先后/互斥/条件。地址序 BeginPlay 在前，静态定不了。
**证据等级：** `实测`（本步真实 gdb 测序观察）、`推断`（由符号/反汇编/DWARF 推导）、`未验证`（未实测）。锚点未命中如实报阶段原因。

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| T20-14 断链是否闭合 | **闭合**——实测执行序 = 地址序：**BeginPlay 4 循环（Pre→Begin→Post→PostNet）全部先于 PostLoadGame 派发**，两轮 LoadMap 一致 | 实测 |
| guard `[ebp-0x48bc]` 实测值 | **PostLoadGame_dispatch 时 guard=0**（两轮皆 0）；guard 写点 **write_0（0x81dc717）命中、write_1（0x81dcf3a）未命中** | 实测 |
| guard 语义 | guard==0 → **跳过** PostLoadGame actor 循环（`je 0x81dcbc4`）；guard!=0 → 分发 `ENGINE_PostLoadGame`（FName 0x86371b4）给 actors。**启动期 guard=0 → PostLoadGame 不派发** | 实测 |
| 启动期 LoadMap 路径 | **两轮，均在 `UGameEngine::Init` 内**：①Init 直接 LoadMap（初始图，PendingLevel=NULL）②Init→Browse→LoadMap（正式关，带 PendingLevel）。**非游戏内旅行** | 实测 |
| TravelInfo 是否参与 | **否**——`TravelInfo=0x0`（两轮皆 NULL）；TravelInfo_consume/SetClientTravel/ExportTravel/oldPC_destroy_loop 启动期全不触发（无旧 PC、非旅行） | 实测 |
| `game/` 本体 | **未动**——运行前后 1151 文件快照一致 | 实测 |
| 铁律 | 全守——只观察（断点/读寄存器内存/回溯），不改逻辑、不写内存、未碰 .usa、未下载新工具 | 实测 |

**一句话：T20-14 静态断链实测闭合——BeginPlay 4 循环在每次 LoadMap 内先于 PostLoadGame 派发完成；启动期 guard=0 使 PostLoadGame actor 循环被跳过；启动期两轮 LoadMap 均为 Init 内路径（初始图 + Browse 正式关），TravelInfo 不参与。**

---

## 1. 启动期测序（任务 1，题眼）

### 1.1 方法与锚点（实测）

gdb run 模式（`runtime/gamecopy/System`，`launch_game2.sh` 同套环境变量），Python 断点 API 在 `run` 前设全部锚点，命中自动记录（序号/时间戳/锚点名/关键寄存器/guard 值）后自动 continue，60 秒窗口（启动到版权画面稳定）。

**锚点全 13 个，addr2line 全验证**（`game/` 只读 ELF）：

| 锚点 | 地址 | 符号/源码 |
|---|---|---|
| LoadMap_ENTRY | 0x081d6b60 | `UGameEngine::LoadMap`（nm 入口） |
| SetClientTravel | 0x081d6320 | `UGameEngine::SetClientTravel`（UnGame.cpp:2554） |
| ExportTravel | 0x081d6860 | `ExportTravel`（UnGame.cpp:2512） |
| oldPC_destroy_loop | 0x081d6fb7 | LoadMap（UnGame.cpp:1524） |
| SpawnPlayActor | 0x081db028 | LoadMap（UnGame.cpp:1852） |
| TravelInfo_consume | 0x081dbf62 | LoadMap（UnGame.cpp:1744） |
| BeginPlay_1_PreBeginPlay | 0x081dc37d | LoadMap（EngineClasses.h:1032） |
| BeginPlay_2_BeginPlay | 0x081dc3e4 | LoadMap（EngineClasses.h:1036） |
| BeginPlay_3_PostBeginPlay | 0x081dc530 | LoadMap（EngineClasses.h:1018） |
| BeginPlay_4_PostNetBeginPlay | 0x081dc5d5 | LoadMap（EngineClasses.h:990） |
| GUARD_write_0 | 0x081dc717 | `mov [ebp-0x48bc],0`（UnGame.cpp:1992） |
| PostLoadGame_dispatch | 0x081dca88 | LoadMap 读 guard（UnGame.cpp:2328） |
| GUARD_write_1 | 0x081dcf3a | `mov [ebp-0x48bc],1`（UnGame.cpp:2263） |
| ULevel_DetailChange | 0x081f5400 | `ULevel::DetailChange`（UnLevel.cpp:132） |

**DetailChange 说明**：`ENGINE_DetailChange` FName（0x86372d0）无静态调用点（脚本事件经 ProcessEvent 动态派发，全二进制仅 2 处引用：UEngine::Init 构造 + ULevel::DetailChange 自身）；故用其 **native 实现 `ULevel::DetailChange 0x081f5400`** 作观测点（事件派发时命中）。

### 1.2 命中序列表（实测，`runtime/logs/gdb_loadmap_seq.log`，285 条命中）

**锚点块结构（连续同名命中归块）：**

| 块 | 锚点 | 命中数 | SEQ 范围 | 时间 |
|---|---|---|---|---|
| **第一轮 LoadMap（初始图，14 actor）** ||||
| 1 | LoadMap_ENTRY | 1 | 1 | 9.71s |
| 2 | BeginPlay_1_PreBeginPlay | 14 | 2-15 | 12.93s |
| 3 | BeginPlay_2_BeginPlay | 14 | 16-29 | 12.93-12.94s |
| 4 | BeginPlay_3_PostBeginPlay | 14 | 30-43 | 12.94-12.97s |
| 5 | BeginPlay_4_PostNetBeginPlay | 14 | 44-57 | 12.97s |
| 6 | **GUARD_write_0** | 1 | 58 | 12.97s |
| 7 | **PostLoadGame_dispatch（guard=0）** | 1 | 59 | 12.97s |
| 8 | ULevel_DetailChange | 1 | 60 | 12.97s |
| **第二轮 LoadMap（Browse 正式关，55 actor）** ||||
| 9 | LoadMap_ENTRY | 1 | 61 | 12.99s |
| 10 | BeginPlay_1_PreBeginPlay | 55 | 62-116 | 15.12-15.14s |
| 11 | BeginPlay_2_BeginPlay | 55 | 117-171 | 15.14-15.16s |
| 12 | BeginPlay_3_PostBeginPlay | 55 | 172-226 | 15.16-15.18s |
| 13 | BeginPlay_4_PostNetBeginPlay | 55 | 227-281 | 15.18-15.20s |
| 14 | **GUARD_write_0** | 1 | 282 | 15.20s |
| 15 | **PostLoadGame_dispatch（guard=0）** | 1 | 283 | 15.20s |
| 16 | ULevel_DetailChange | 2 | 284-285 | 15.20-16.42s |

**命中总计**：LoadMap_ENTRY 2、BeginPlay_1/2/3/4 各 69（=14+55）、GUARD_write_0 2、PostLoadGame_dispatch 2、ULevel_DetailChange 3；**TOTAL_SEQ 285**。

### 1.3 实际执行顺序（实测，题眼答案）

**每轮 LoadMap 内实测执行序（两轮一致）：**
```
LoadMap_ENTRY
  → BeginPlay_1_PreBeginPlay   × N（N=14 / 55）
  → BeginPlay_2_BeginPlay      × N
  → BeginPlay_3_PostBeginPlay  × N
  → BeginPlay_4_PostNetBeginPlay × N
  → GUARD_write_0（[ebp-0x48bc] = 0）
  → PostLoadGame_dispatch（读 guard=0 → 跳过 actor 循环）
  → ULevel_DetailChange
```

**关键：BeginPlay 4 循环（按 Pre→Begin→Post→PostNet 顺序，每轮遍历全部 actor）全部先于 PostLoadGame 派发。** 地址序（BeginPlay 锚点 0x81dc3xx 在 PostLoadGame 0x81dca88 之前）= **实际执行序**——静态地址序猜测被实测证实。

### 1.4 guard `[ebp-0x48bc]` 实测（任务 1 要求）

- **PostLoadGame_dispatch（0x81dca88）命中时读 guard**：两轮均 **`GUARD[ebp-0x48bc]=0`**（`gdb_loadmap_seq.log` SEQ 59 / SEQ 283）。
- **GUARD_write_0（0x81dc717，写 0）**：命中 2 次（每轮 1 次）。断点处读到的是**写前旧值**（SEQ 58 读到 697865616=未初始化栈值；写指令 `mov [ebp-0x48bc],0` 随后执行）。
- **GUARD_write_1（0x81dcf3a，写 1）**：**未命中**（启动期两轮皆走 write_0 路径）。
- **guard 写点分支条件（反汇编实锤）**：
  - `0x81db676: test BYTE PTR [eax+0x36c],0x4`（Level 对象 +0x36c 的 bit2）
  - `0x81db680: jne 81dcf20`（bit2 置位 → write_1 路径：`GetLevelInfo` + 环境音复制 `fld/fstp` + `mov [ebp-0x48bc],1`）
  - 否则 → `FixUpLevel()` + write_0 路径（`mov [ebp-0x48bc],0`）
  - **启动期 Level +0x36c bit2 未置位 → 走 write_0 → guard=0。**
- **guard 语义（反汇编实锤）**：
  - `0x81dca8d: mov ecx,[ebp-0x48bc]`（读 guard）
  - `0x81dca9e: test ecx,ecx` → `0x81dcaa0: je 81dcbc4`（**guard==0 → 跳过 PostLoadGame actor 循环**，直达 0x81dcb0b）
  - guard!=0 → 继续 `0x81dcac6: mov eax,ds:0x86371b4`（**ENGINE_PostLoadGame FName**）→ FindFunctionChecked → 分发 PostLoadGame 给 actors。
  - **结论：guard 是 PostLoadGame actor 分发的开关；启动期 guard=0 → PostLoadGame 不派发给 actor。**

### 1.5 未命中锚点及阶段原因（如实）

| 锚点 | 命中 | 阶段原因 |
|---|---|---|
| oldPC_destroy_loop（0x081d6fb7） | 0 | 启动期**无旧 PC**（首轮加载，无前一关卡的 PlayerController 需销毁） |
| SpawnPlayActor（0x081db028） | 0 | 启动期路径不经此 SpawnPlayActor 分支（该分支属旅行/玩家生成路径） |
| TravelInfo_consume（0x081dbf62） | 0 | `TravelInfo=0x0`（两轮皆 NULL）——**启动期非旅行，无 TravelInfo** |
| SetClientTravel（0x081d6320） | 0 | 非游戏内旅行（启动期由 Init/Browse 直接调 LoadMap，不经 ClientTravel） |
| ExportTravel（0x081d6860） | 0 | 同上，非旅行路径 |
| GUARD_write_1（0x081dcf3a） | 0 | Level +0x36c bit2 启动期未置位（无环境音复制需求） |

**这些锚点须进关卡 + 旅行交互（ClientTravel/地图切换）或特定 Level 标志才触发——启动期结构性不命中，非断点失效。**

---

## 2. 判定（任务 2）

### 2.1 BeginPlay 4 循环 vs PostLoadGame：先后/互斥判定（实测）

- **先后**：**BeginPlay 4 循环先于 PostLoadGame 派发**（每轮 LoadMap 内，SEQ 实测：BeginPlay 块 SEQ 2-57 / 62-281，PostLoadGame SEQ 59 / 283）。
- **互斥/条件**：**非互斥，是顺序 + guard 门控**。BeginPlay 4 循环无条件执行（每 actor 遍历）；PostLoadGame 派发受 guard `[ebp-0x48bc]` 门控——**启动期 guard=0 → PostLoadGame actor 循环被跳过**（`je 0x81dcbc4`）。
- **与 T20-14 静态地址序对照**：静态地址序 BeginPlay 锚点（0x81dc37d/e4/530/5d5）在 PostLoadGame（0x81dca88）之前——**实测执行序与地址序一致**。**T20-14 admitted 断链「BeginPlay vs PostLoadGame 顺序」闭合**：顺序确定（BeginPlay 前、PostLoadGame 后），且启动期 PostLoadGame 因 guard=0 实际不派发。

### 2.2 启动期 LoadMap 路径 + TravelInfo（实测，`runtime/logs/gdb_loadmap_url.log`）

**两轮 LoadMap 均在 `UGameEngine::Init` 内（启动期），调用链实测：**

**第一轮（初始图）：**
```
main (SDLLaunch.cpp:1215)
 → InitEngine (SDLLaunch.cpp:703)
 → UGameEngine::Init (UnGame.cpp:475)
 → UGameEngine::LoadMap (UnGame.cpp:1314)   [PendingLevel=0x0 NULL, TravelInfo=0x0]
```
- PendingLevel=NULL，OutURL=0x0——**Init 直接加载初始地图**（无浏览、无旅行）。

**第二轮（Browse 正式关）：**
```
main (SDLLaunch.cpp:1215)
 → InitEngine (SDLLaunch.cpp:703)
 → UGameEngine::Init (UnGame.cpp:548)
 → UGameEngine::Browse (UnGame.cpp:1213)
 → UGameEngine::LoadMap (UnGame.cpp:1314)   [OutURL=0xffff9e6c, PendingLevel=0xffff9e6c, TravelInfo=0x0]
```
- 经 `Browse`（UnGame.cpp:1213）加载，带 PendingLevel——**Init 后段经 Browse 加载正式关**。

**判定**：
- 启动期 LoadMap 是 **Init 内路径**（①初始图直接加载 ②Browse 正式关），**非本地旅行、非 `?load=`、非 ClientTravel**。
- **TravelInfo 全程 NULL（0x0）——不参与启动期加载**。TravelInfo_consume 锚点结构性不命中。
- 两轮均 `this=0x95c92e0`（同一 UGameEngine 实例）。

---

## 3. 目标对齐（任务 3）

### 3.1 GUR 进展判定

| GUR | 定义 | 本步进展 | 等级 |
|---|---|---|---|
| **GUR-058** | （LoadMap/BeginPlay/PostLoadGame 时序相关） | **本步直接闭合**：BeginPlay 4 循环先于 PostLoadGame、guard 门控语义、启动期两轮 Init 内路径全实测 | 实测 |
| **GUR-032** | （actor 生命周期/旅行相关） | **部分推进**：actor 生命周期事件顺序（Pre→Begin→Post→PostNet）+ LoadMap 内位置实测；旅行路径（ClientTravel/TravelInfo）启动期不触发，须进关卡 | 实测+未验证 |
| **GUR-004** | （对象加载/PostLoad 相关） | **部分推进**：guard=0 致 PostLoadGame 启动期不派发实测；ConditionalPostLoad/EndLoad/CreateExport 加载链第 3 步已实测 | 实测 |

### 3.2 仍需进关卡交互才能测的（列明触发条件）

| 目标 | 触发条件 | 等级 |
|---|---|---|
| TravelInfo 消费（0x081dbf62） | 进关卡后触发**地图旅行**（ClientTravel/存档旅行/关卡切换） | 未验证 |
| SetClientTravel（0x081d6320）/ ExportTravel（0x081d6860） | 同上（游戏内旅行） | 未验证 |
| oldPC_destroy_loop（0x081d6fb7） | **有旧 PC 的关卡切换**（从前一关 LoadMap 到新关，销毁旧 PlayerController） | 未验证 |
| SpawnPlayActor（0x081db028） | 旅行/玩家生成路径（进关卡生成玩家 Pawn） | 未验证 |
| GUARD_write_1（0x081dcf3a，guard=1） | Level +0x36c **bit2 置位**的关卡（环境音复制路径）——须特定关卡或旅行 | 未验证 |
| PostLoadGame 实际派发（guard!=0） | 同上——须 guard=1 路径（bit2 置位关卡）才分发 PostLoadGame 给 actor | 未验证 |
| GameState struct travel / .usa 内容 | 旅行 + C5 授权 | 未验证 |

**注**：这些目标的断点/方法本步已就绪（同套 gdb 测序脚本），**进关卡 + 旅行交互后可直接复用**——但须先解决输入注入（第 2 步限制：无 xdotool/不调显示），或经存档旅行等无需连续输入的路径（须 .usa 授权边界确认）。

---

## 4. 铁律遵守核查（实测）

| 铁律 | 遵守情况 | 证据 |
|---|---|---|
| game/ 本体只读，只在副本跑 | **遵守** | 运行前后 1151 文件快照 diff 一致；副本 `runtime/gamecopy` 内操作 |
| gdb 只观察，不改逻辑、不写内存补丁 | **遵守** | 仅断点计数/读寄存器内存/回溯；**未写任何内存、未改寄存器、未注入代码** |
| 不下载新工具、不装 xdotool、不调显示 | **遵守** | 未下载、未装、未调 X 配置 |
| 不碰 .usa 内容 | **遵守** | 本步无 .usa 产生/触碰 |
| 日志留存 runtime/ | **遵守** | `runtime/logs/gdb_loadmap_seq.log`（296 行）+ `gdb_loadmap_url.log`（32 行） |
| 结论标证据等级 | **遵守** | 全文实测/推断/未验证标注 |
| 锚点未命中如实报阶段原因 | **遵守** | §1.5 逐锚点写明结构性不命中原因（无旧 PC/非旅行/bit2 未置位） |

---

## 5. 交付物与分支

- **报告：** `runtime/RUNTIME_LOADMAP_SEQ_REPORT.md`（本文件）
- **gdb 日志证据：**
  - `runtime/logs/gdb_loadmap_seq.log`（285 条命中序列 + 总计，296 行）
  - `runtime/logs/gdb_loadmap_url.log`（两轮 LoadMap 入口 URL/PendingLevel/回溯，32 行）
- **分支：** 沿用 `rebuild/stp-ucc-trial`
- **`game/` 未动：** 运行前后快照一致（§4）

---

## 6. 未验证项清单（诚实声明）

- **TravelInfo 消费 / SetClientTravel / ExportTravel / oldPC_destroy_loop / SpawnPlayActor**——启动期结构性不命中（非旅行/无旧 PC），须进关卡+旅行交互（`未验证`）。
- **GUARD_write_1（guard=1）路径 + PostLoadGame 实际派发**——须 Level +0x36c bit2 置位关卡（`未验证`）。
- **GameState struct travel / .usa 内容**——须旅行 + C5 授权（`未验证`）。
- **URL 对象字段精读**——§2.2 URL ref 读数有 this/arg0 混淆歧义（esp entry 点偏移），但**调用链（Init/Browse→LoadMap）已决定性**，URL 字段精读非必需（`未验证`字段细节，`实测`调用链）。
- **guard 写前旧值语义**——SEQ 58 读到未初始化栈值（697865616），write_0 随后覆盖；旧值本身无意义（`实测`写点行为，旧值语义不深究）。
- **跨重启 guard/序列稳定性**——本步单次启动观测；多轮一致性须重复测序（`未验证`，但两轮 LoadMap 内序列一致已部分佐证）。

---

## 7. 结论

1. **T20-14 静态断链实测闭合**：BeginPlay 4 循环（Pre→Begin→Post→PostNet，每轮遍历全部 actor）**先于** PostLoadGame 派发；实测执行序 = 静态地址序。两轮 LoadMap（初始图 14 actor + Browse 正式关 55 actor）序列一致。
2. **guard `[ebp-0x48bc]` 实测**：PostLoadGame_dispatch 时 guard=0（两轮）；write_0 命中、write_1 未命中；guard 是 PostLoadGame actor 分发开关（guard==0 → `je` 跳过循环），启动期 guard=0 → **PostLoadGame 不派发给 actor**。
3. **guard 写点分支（反汇编实锤）**：Level +0x36c bit2 置位 → write_1（环境音复制）；否则 FixUpLevel + write_0。启动期 bit2 未置位 → write_0。
4. **启动期 LoadMap 路径（实测）**：两轮均在 `UGameEngine::Init` 内——①Init 直接 LoadMap（初始图，PendingLevel=NULL）②Init→Browse→LoadMap（正式关，带 PendingLevel）；**非旅行，TravelInfo=NULL 不参与**。
5. **未命中锚点如实报**：oldPC_destroy_loop/SpawnPlayActor/TravelInfo_consume/SetClientTravel/ExportTravel/GUARD_write_1 启动期结构性不命中（无旧 PC/非旅行/bit2 未置位），须进关卡+旅行交互。
6. **铁律全守**：只观察不改写、game/ 未动、未碰 .usa、未下载新工具/不调显示、未命中如实报原因。
7. **GUR 进展**：GUR-058 本步直接闭合（LoadMap 时序）；GUR-032/004 部分推进（actor 生命周期/加载链实测，旅行路径须进关卡）。

---

**报告结束。** LoadMap 锚点测序实测闭合 T20-14 断链（BeginPlay 前、PostLoadGame 后、guard 门控、启动期 Init 内路径）；旅行/destroy/GameState 须进关卡交互，如实报未验证。
