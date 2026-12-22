# 运行时验证第 6 步 — 实机旅行/存读档/死亡观察（RUNTIME_TRAVEL_LIVE_REPORT）

**日期：** 2026-12-22（实机运行：2026-12-21）
**工程根：** `/home/ou/Projects/postal_rebuilt`
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`；fork 分支 `rebuild/stp-ucc-trial` 第 5 步 head `f82e4061c2703e3c5df8daed588fef7f53a66c9b`
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip 带 debug_info）；全部运行在副本 `runtime/gamecopy/`
**授权范围（用户批准）：** 以 xdotool 做按键注入 + 必要的窗口/显示对齐；`game/` 只读；gdb 只观察（不改逻辑、不写内存补丁）；`.usa` 只允许存在性/大小/时间/哈希/复制，**禁止解析内容**（内容解析须另行授权）；除已批准的 xdotool 外不引入新工具；显示变更须前后记录且可逆。
**证据等级：** `实测`（本步真实执行并观察）、`推断`（由符号/反汇编/DWARF/日志/源码推导）、`未验证`（未实测）。
**登记边界：** 本步只新增运行时证据；`native/` 与 GUR 权威登记（含 GUR-061 `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED`）**未修改**。

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| 实机触发旅行并走完整锚点链 | **能**——run5 完整链（13 个锚点含 4 个 BP 循环，4111/4111/4111/4109 次）+ run6 9 锚点带寄存器/对象扫描 | 实测 |
| 旅行阶段 guard | **guard=0**——`GUARD_write_0` + `PostLoadGame_dispatch GUARD=0`，`TravelInfo_consume` 不触发 | 实测 |
| 读档阶段 guard | **guard=1**——`TravelInfo_consume` + `GUARD_write_1` + `PostLoadGame_dispatch GUARD=1`（run5 两次、run6 一次捕获） | 实测 |
| GUR-061 跨旅行对象指针同一性 | **不保持**——`ExportTravel` 携带 `Startup.AWPostalDude0` @0x22f74aa0 / `Startup.AWGameState0` @0x2304e290；到达后为**新实例** `suburbs-3.AWGameState1` @0x4ed5b900，旧对象 flags 变 `0xc280…`（含 `RF_Destroyed`） | 实测 |
| GameState 载体恢复方式 | 脚本层载体：`SendPlayerTo` 把 GameState 加入玩家 inventory → 到达后 `PostTravel` 按类查找取回（新对象，非原指针）；日志 `got GameState from player inventory` | 实测（日志/指针）+ 推断（脚本机制解释） |
| 存档 `.usa` 生成与落点 | **生成**——autosave `Save21.usa`、QuickSave `Save20.usa`，落点 `~/.lgp/postal2/Save/`，日志 `Save.tmp → Save2x.usa`；两次运行均实测 | 实测 |
| 读档 `?load=` 路径 | **能**——`LoadMostRecentGame Slot=20` → `LoadGame Slot=20` → `Browse ...?load=20` → `LoadMap ..\Save\Save20.usa?...&load` → guard=1 → 新 `PackageN` 实例 + `Loaded a saved game (using the loaded GameState)` | 实测 |
| 死亡覆盖层与死亡回退/读档 | **观察到**——`K` 后出现死亡覆盖层；run5 约 28s 后（无输入）日志 `GameOverRestart is happening while Dead.` 自动读档；run6 按 `F8` 从死亡覆盖层读档恢复可玩画面 | 实测（现象/链路）；自动回退触发机制 未验证 |
| 死亡掉落/库存守恒 | **未验证**——未做物品清点，未观测掉落；源码 `P2Pawn.DropArmorDead` 为 STUB，`GameInfo.Killed→DiscardInventory` 仅静态 | 未验证 |
| `.usa` 内容 | **未解析**——仅 stat/sha256/cp | 实测 |
| `game/` 与铁律 | **未动**——`git status --short game/` 为空，1151 文件；全部运行在副本；gdb 仅观察 | 实测 |

**一句话：本步以实机验证关闭了第 5 步的旅行回调全链、GUR-061 旅行前后指针同一性、guard=1 本体、存档生成/落点与 `?load=` 链路；核心发现是**旅行不保持 GameState 对象指针（跨关卡重新实例化 + 按类查找恢复）**；死亡覆盖层/读档回退已观察，但**死亡掉落与库存守恒仍未验证**。**

---

## 1. 测试环境、授权执行与两次运行设计（实测）

### 1.1 运行方式

- **副本启动（两次相同）：** 在 `runtime/gamecopy/System` 下执行：
  ```
  DISPLAY=:0 SDL_AUDIODRIVER=alsa SDL_VIDEODRIVER=x11 \
  LD_LIBRARY_PATH="$PWD/i386libs:$PWD" LIBGL_DRIVERS_PATH="$PWD/i386libs/dri" \
  ALSA_CONFIG_PATH="$PWD/asoundrc" setsid ./postal2-bin "-log" > ... 2>&1 < /dev/null &
  ```
- **输入注入：** xdotool 3.20160805.1 + libxdo3 自解包于 `/tmp/opencode/step6/deb/xtd`（**未 root 安装、未改系统**），`LD_LIBRARY_PATH=/tmp/opencode/step6/deb/xtd/usr/lib/x86_64-linux-gnu`，仅用 XTest `xdotool key`。
- **焦点/置顶流程：** 每次按键前执行 `wmctrl -i -a 0x01800017`、`wmctrl -i -r 0x01800017 -b add,above`，并核对 `xdotool getwindowfocus getwindowname` 为 `POSTAL 2`；异常与恢复记录见 §7。
- **gdb 观测：** 仅下断点、读寄存器/内存、扫描 `GObjObjects`；不写内存、不改逻辑。run5 采集完以 `SIGINT` 分离（15:03:16，`gdb_out` 显示 `[Inferior 1 ... detached]`）；run6 由游戏正常退出结束（16:33:52，`[Inferior 1 (process 3446469) exited normally]`）。
- **只读/边界：** 全部运行使用 `runtime/gamecopy/`；`game/` 未启动、未写入。`.usa` 仅 `stat`/`sha256sum`/`cp`。

### 1.2 两次实机运行

| 运行 | 设计目的 | 关键结果 | 等级 |
|---|---|---|---|
| run5（PID 3436183，约 14:32 启动，15:06:27 TERM 退出） | 完整菜单导航 + 旅行 + 存档/读档 + 死亡 + 通用 UObject 扫描；13 锚点（含 BP 循环） | 完整锚点链（§2.1）、新游戏 guard=0 旅行、死亡 `GameOverRestart` 自动读档 guard=1、两次 `F8` 读档、Save20/21 生成、UObject 扫描（§2.4） | 实测 |
| run6（PID 3446469，15:06:39 启动，16:33:52 正常退出） | 受控复跑：`ptr_observe.gdb` 记录 9 锚点寄存器 + `ExportTravel` 入参对象解析 + `LoadMap_ENTRY`/`PostLoadGame_dispatch` 时点 `GObjObjects` 扫描 | 旅行前后指针直接对比（§2.2/§3）、guard=0/1 复现、`F8` 读档复现、Save20/21 重新生成 | 实测 |

**菜单导航实测（两次一致）：** 主菜单（无默认高亮）→ `Down` + `Return` New Game → Select Game Mode（POSTAL 2 已选）→ `Return` 设置页（Skip Intro 已 ✓，为 run5 持久化结果，未重复切换）→ `Down` 选 Start + `Return` → How to Play 页 `Down` 选 Start + `Return` → 旅行。run5 的 Start 确认时刻 14:51:21；run6 为 15:32:58（run6 锚点 `SetClientTravel #1` 在附着后 t=1564.33s，与 15:32:58 对应）。截图：`run6_select_mode.png`、`run6_settings.png`、`run6_howto_play.png`。

---

## 2. 实机旅行链（任务 1，实测）

### 2.1 run5 完整锚点链（含 BP 循环）

证据：`runtime/logs/step6_run5_anchors.log`（16,479 行，脚本 `step6_anchor_script.gdb`）、`runtime/evidence/step6/Postal2_run5_full.log`。

| 序 | 锚点 / 地址 | 命中次数 | 时刻（相对附着 t） | 关键值 / 日志对照 | 等级 |
|---|---|---|---|---|---|
| 1 | `SetClientTravel` 0x081d6320 | 1 | t=1002.58s | ecx=0x081d6320；日志 436–438 `PreTravel` + `SendPlayerTo added/discarded TheGameState` | 实测 |
| 2 | `ExportTravel` 0x081d6860 | 2 | t=1002.59s | ecx=0/0xfff316e6；日志 441–442 `Exporting travelling actor of class GameTypes.AWPostalDude` / `AWGameState` | 实测 |
| 3 | `LoadMap_ENTRY` 0x081d6b60 | 1 | t=1002.59s | 日志 443–444 `Browse` / `LoadMap: suburbs-3?...` | 实测 |
| 4 | `oldPC_destroy` 0x081d6fb7 | 1 | t=1002.76s | ecx=0x1 | 实测 |
| 5 | `BP1_PreBeginPlay` 0x081dc37d | 4111 | 约 t=1002.6–1011.9s | 全部 ecx=0 | 实测 |
| 6 | `BP2_BeginPlay` 0x081dc3e4 | 4111 | 同上 | 全部 ecx=0 | 实测 |
| 7 | `BP3_PostBeginPlay` 0x081dc530 | 4111 | 同上 | 全部 ecx=0 | 实测 |
| 8 | `BP4_PostNetBeginPlay` 0x081dc5d5 | 4109 | 同上 | 全部 ecx=0 | 实测 |
| 9 | `GUARD_write_0` 0x081dc717 | 1 | t=1011.92s | ecx=0x00000009 | 实测 |
| 10 | `ULvl_SpawnPlayActor` 0x081f2c20 | 1 | t=1011.92s | ecx=0xfff4e8a4 | 实测 |
| 11 | `PostLoadGame_dispatch` 0x081dca88 | 1 | t=1011.96s | ecx=0x000004b0，`GUARD=0`（[ebp-0x48bc]） | 实测 |

**日志闭环（实测）：** 核心行：444 `LoadMap: suburbs-3?...` → 656–657 `Incoming travelling actor of class GameTypes.AWPostalDude` / `AWGameState` → 658 `suburbs-3.GameSinglePlayer0 PostTravel(): Continuing existing game (got GameState from player inventory)` → 664 `P2Screen.PostTravel()`。随后成功进入可玩状态与 day-start 自动存档（`Save21.usa`，日志 685–690）。

### 2.2 run6 寄存器/指针级旅行链

证据：`runtime/logs/step6_run6_observe.log`（61 行，脚本 `step6_run6_ptr_observe.gdb`）、`runtime/evidence/step6/Postal2_run6_full.log`。

| 序 | 锚点 | run6 时刻 / 关键寄存器 | 说明 | 等级 |
|---|---|---|---|---|
| 1 | `SetClientTravel` #1 | t=1564.33s eax=0x2259c010 edx=0x09e6d210 ecx=0x081d6320 | 日志 472–476 `Export travel for: Player` / `Exporting AWPostalDude` / `AWGameState` / `Browse` / `LoadMap suburbs-3?...` | 实测 |
| 2 | `ExportTravel` #1 | t=1564.34s edx=**0x22f74aa0** → `Startup.AWPostalDude0 [AWPostalDude] flags=0x02001001`；esi=0x1 | 第 1 个旅行对象 = 旧 PostalDude | 实测 |
| 3 | `ExportTravel` #2 | t=1564.34s edx=**0x2304e290**（esi 同值）→ `Startup.AWGameState0 [AWGameState] flags=0x02000001` | 第 2 个旅行对象 = 旧 GameState | 实测 |
| 4 | `LoadMap_ENTRY` #1 | t=1564.34s；扫描 t=1564.83s num=65006 matches=3 | 出发侧对象：Startup GameState/PostalDude/DudePlayer | 实测 |
| 5 | `oldPC_destroy` #1 | t=1565.04s | — | 实测 |
| 6 | `GUARD_write_0` #1 | t=1570.21s ecx=0x00000009 | 日志 476 加载后 → 688–690 到达 → 690 `got GameState from player inventory` | 实测 |
| 7 | `ULvl_SpawnPlayActor` #1 | t=1570.21s | — | 实测 |
| 8 | `PostLoadGame_dispatch` #1 | t=1570.25s edx=0x4b1 ecx=0x4b0 `GUARD=0`；扫描 t=1570.86s num=83715 matches=7 | 到达侧新对象见 §3 | 实测 |

**run6 到达侧扫描（PostLoadGame_dispatch#1，实测）：**
```
Startup.AWDudePlayer0     0x2265f060 flags=0xc2801041
Startup.AWPostalDude0     0x22f74aa0 flags=0xc2801041
Startup.AWGameState0      0x2304e290 flags=0xc2800041
suburbs-3.GameSinglePlayer0 0x3af2bf40 flags=0x02001001
suburbs-3.AWDudePlayer1   0x4e37e030 flags=0x02001001
suburbs-3.AWPostalDude1   0x4ecb2190 flags=0x02001001
suburbs-3.AWGameState1    0x4ed5b900 flags=0x02000001
```

### 2.3 GUR-061 跨旅行指针同一性（实测关闭）

**结论（实测）：旧 `Startup.AWGameState0` 与旧 `Startup.AWPostalDude0` 均未被原指针带入目的地；到达后是 `suburbs-3` 包内的新实例，且旧对象 flags 变为含 `RF_Destroyed` 的 `0xc280…`。**（flag 解码来自 gdb `EObjectFlags` 枚举：0x00800000=`RF_Destroyed`、0x00000040=`RF_TagGarbage`、0x80000000=`RF_DebugDestroy`、0x40000000=`RF_DebugSerialize`、0x02000000=`RF_HasStack`。）

| 对象 | 旅行前（ExportTravel 入参） | 到达后（suburbs-3 新实例） | 二次读档后（Package1 新实例） | 指针保持？ | 等级 |
|---|---|---|---|---|---|
| GameState | `Startup.AWGameState0` **0x2304e290** flags=0x02000001 | `suburbs-3.AWGameState1` **0x4ed5b900** flags=0x02000001 | `Package1.AWGameState1` **0x503a6530** flags=0x62070041 | **否** | 实测 |
| PostalDude | `Startup.AWPostalDude0` **0x22f74aa0** flags=0x02001001 | `suburbs-3.AWPostalDude1` **0x4ecb2190** flags=0x02001001 | `Package1.AWPostalDude1` **0x5038d9b0** flags=0x62070041 | **否** | 实测 |
| DudePlayer | `Startup.AWDudePlayer0` 0x2265f060 flags=0x02001001（扫描） | `suburbs-3.AWDudePlayer1` **0x4e37e030** flags=0x02001001 | `Package1.AWDudePlayer1` **0x4fa7dc90** flags=0x62070041（另有 `Package1.AWDudePlayer2` 0x3aea6f00 flags=0x82801001） | **否** | 实测 |
| GameSinglePlayer | — | `suburbs-3.GameSinglePlayer0` 0x3af2bf40 flags=0x02001001 | `Package1.GameSinglePlayer0` **0x4f850830** flags=0x62070041 | — | 实测 |

**旧对象销毁迹象（实测）：**
- 旅行后 `PostLoadGame_dispatch#1` 扫描：旧 `Startup.AWDudePlayer0/AWPostalDude0` flags=0xc2801041、旧 `Startup.AWGameState0` flags=0xc2800041（含 `RF_Destroyed`）；新 `suburbs-3` 对象 flags=0x02000001/0x02001001（不含 `RF_Destroyed`）。
- 读档开始前 `LoadMap_ENTRY#2`（t=1910.45s）扫描：旧 `Startup` 仍为 `0xc280…`；`suburbs-3` 对象 flags 为 0x42071011/0x42070011（过渡态，未见 `RF_Destroyed` 位）。
- 读档后 `PostLoadGame_dispatch#2`（t=1912.94s）扫描：旧 `suburbs-3` 对象 flags 变为 0xc2871051 / 0xc2870051（含 `RF_Destroyed`）；新 `Package1` 对象 flags=0x62070041（不含 `RF_Destroyed`）。

**载体机制对照（日志实测 + 脚本静态推断）：**
- run6 日志 469–470：`SendPlayerTo(): added GameState to player's inventory` → `discarded TheGameState`；688–690 到达 `Incoming travelling actor of class GameTypes.AWPostalDude` / `AWGameState` → `PostTravel(): Continuing existing game (got GameState from player inventory)`。
- 日志与新对象指针共同说明：GameState 由脚本层 inventory 载体循环（`AddInventory` / `FindInventoryType`，第 5 步前静态证据）恢复，**不是** native 指针恒等传递；native 侧只观察到 `ExportTravel`/`SpawnPlayActor` 调用。该解释与第 5 步前 GUR-061 静态结论一致（`推断`，运行现象为 `实测`）。

### 2.4 run5 多次读档后的 GameState 实例（实测）

证据：`runtime/logs/step6_run5_objscan.log`（15:05:27 扫描，run5 完成 travel + load#1 + load#2 + load#3 后）。`GObjObjects num=118751`：

| 实例 | 地址 | flags | 备注 | 等级 |
|---|---|---|---|---|
| `Startup.AWGameState0` | 0x23271fe0 | 0xc2800041 | 初始 GameState，含 `RF_Destroyed` | 实测 |
| `suburbs-3.AWGameState1` | 0x4ef83610 | 0x42070051 | 旅行到达时实例 | 实测 |
| `Package3.AWGameState1` | 0x53b3bf30 | 0xe2870041 | 第二次读档（run5 load#2）后实例；含 `RF_Destroyed` | 实测 |
| `Package5.AWGameState1` | 0x578d7870 | 0x62070041 | 第三次读档（run5 load#3）后实例；存活 | 实测 |
| `Package1.*` | — | — | 扫描时已不在 `GObjObjects`（原因/回收时机**未验证**） | 未验证 |

**推断：** 每次读档都会在目标存档包（`Package1`/`Package3`/`Package5`）中重新实例化 GameState/PostalDude/GameSinglePlayer，并将上一代对象置为待销毁/已销毁；因此跨旅行、跨读档均**不保持对象地址**。

### 2.5 guard=0 与 guard=1 两条路径（实测）

| 路径 | 触发器 | 锚点特征（run5 相对 t / run6 相对 t） | 日志特征 | 等级 |
|---|---|---|---|---|
| **guard=0** 新游戏旅行 | 菜单 Start（`LocalTravel`/`SendPlayerTo` 路径） | `GUARD_write_0`（run5 t=1011.92 ecx=9；run6 t=1570.21 ecx=9）→ `PostLoadGame_dispatch GUARD=0`（run5 ecx=0x4b0 t=1011.96；run6 ecx=0x4b0 t=1570.25）；**无** `TravelInfo_consume` | `PostTravel(): Continuing existing game (got GameState from player inventory)`；`Browse: suburbs-3?...`（无 `?load=`） | 实测 |
| **guard=1** 读档 | run5 死亡自动 `GameOverRestart`（load#1） | `TravelInfo_consume` t=1325.21 → `GUARD_write_1` t=1325.70 ecx=0x094f45c0 → `PostLoadGame_dispatch` t=1325.72 ecx=0x1000 **GUARD=1** | 705–712：`GameOverRestart is happening while Dead.` → `LoadMostRecentGame Slot=20` → `LoadGame Slot=20` → `Browse: Index.fuk?...?load=20` → `LoadMap: ..\Save\Save20.usa?...&load` → 869 `Package1...PostTravel(): Loaded a saved game (using the loaded GameState)` | 实测 |
| **guard=1** 读档 | run5 `F8`（load#2） | `TravelInfo_consume` t=1339.33 → `GUARD_write_1` t=1339.89 → `PostLoadGame_dispatch` t=1339.90 ecx=0x4b0 **GUARD=1** | 874–880 同上路径；877 `added GameState to player's inventory`；1036 `Package3...PostTravel(): Loaded a saved game` | 实测 |
| **guard=1** 读档 | run5 `F8`（load#3，15:04:56） | **锚点未捕获**（gdb 已于 15:03:16 分离）；仅日志 | 1041–1047 同上路径；1206 `Package5...PostTravel(): Loaded a saved game` | 日志实测 / 锚点未验证 |
| **guard=1** 读档 | run6 `F8`（死亡覆盖层上，15:38:45） | `TravelInfo_consume` t=1911.77 → `GUARD_write_1` t=1912.24 ecx=0x092d05c0 eax=0x4e052aa0 → `PostLoadGame_dispatch` t=1912.25 ecx=0x1000 **GUARD=1** | 726–732：`LoadMostRecentGame Slot=20` → `LoadGame Slot=20` → `PreTravel` → `added GameState...` → `discarded TheGameState` → `Browse: suburbs-3?...?load=20` → `LoadMap: ..\Save\Save20.usa?...&load` → 889 `Package1...PostTravel(): Loaded a saved game` | 实测 |

**guard=1 实例扫描（run6 PostLoadGame_dispatch#2，t=1912.94s，num=94966，matches=12，实测）：** 除 §2.3 表中旧对象与新 `Package1` 对象外，完整匹配还有 4 条旧 `suburbs-3` 对象（flags 0xc287…/0x4207…）与 `Package1.AWDudePlayer2`（0x3aea6f00，flags=0x82801001）。`Package1.AWGameState1` 0x503a6530 flags=0x62070041 为本次读档后的活对象。

**未验证/诚实说明：**
- run5 load#1 日志 705–712 中，`SendPlayerEx` 出现 `Accessed None 'Pawn'` 且没有 `added GameState to player's inventory` 行，只有 `discarded TheGameState`；load#2 与 run6 均有 `added` 行。该差异原因**未验证**（可能与死亡状态/控制器路径有关，未做寄存器级追踪）。
- run5 load#3 的实际锚点（TravelInfo_consume/GUARD_write_1/GUARD=1）未捕获，仅日志与对象扫描证明走了同型读档路径；锚点级验证**未验证**。

---

## 3. 存档生成与 `?load=` 读档（任务 2，实测）

### 3.1 存档触发与落点

- **落点（实测）：** `~/.lgp/postal2/Save/`。日志明确 `Moving '..\Save/Save.tmp' to '..\Save/Save21.usa'` / `'..\Save/Save20.usa'` + `Save Successful!`。实际文件在 `~/.lgp/postal2/Save/Save20.usa`、`Save21.usa` 观察到，大小/时间与日志时点吻合。
- **槽位：** `Save21` = day-start autosave（`bAutoSave=True bForcedAutoSave=True`）；`Save20` = QuickSave（`bAutoSave=False`，run5 log 691/696 两次写入；run6 log 721 一次写入）。
- **内容边界：** 仅做存在性、大小、mtime、sha256、复制备份；**未读取/解析 `.usa` 内容**。内容解析须另行授权。
- **备份（`.usa` 复制允许）：** `runtime/evidence/step6/Save20_run5.usa.bak`、`Save21_run5.usa.bak`、`Save20_run6.usa.bak`、`Save21_run6.usa.bak`；既有 run1 的 `Save21.usa.bak` 保留未动。

### 3.2 两次运行的存档文件计量（实测）

| 运行 | 槽位/触发 | 日志行 | 最终文件大小 (bytes) | mtime（+0800） | sha256 |
|---|---|---|---|---|---|
| run5 | Save21 autosave（day-start 自动） | 685–690（`Slot=21`、`Moving ... Save21.usa`、`Save Successful!`） | 16,276,855 | 2026-12-21 14:53:09.486544516 | `20285a58d8d6d5cd6a6915d82f51200180a46240ecbc5807349b96a79fab7c64` |
| run5 | Save20 QuickSave（两次，最终为第二次 14:56:13） | 691–695、696–700（`Slot=20` ×2、`Moving ... Save20.usa`、`Save Successful!`） | 16,275,719 | 2026-12-21 14:56:13.485534832 | `83c7c68491a475f457fd73d3dae8749fd251d0c8f68a78b3eaf494a2f12c1d24` |
| run6 | Save21 autosave | 715–720（`Slot=21`、`Moving ... Save21.usa`、`Save Successful!`） | 16,325,887 | 2026-12-21 15:35:51.725817698 | `d3a59446b098b8d7500d4ee0070c4077c607d05f58f57df80d590a5734d39dc9` |
| run6 | Save20 QuickSave（F5 15:36:43 后写入） | 721–725（`Slot=20`、`Moving ... Save20.usa`、`Save Successful!`） | 16,323,110 | 2026-12-21 15:36:44.118863528 | `c7a9373d2bf81af2fa0b74e656e28c8b1055e37b733b915b1553cdaf5e97aaae` |

**说明：** run5 两次 QuickSave 覆盖同一槽位，归档文件是第二次（14:56:13）内容；第一次（约 14:55:50）仅日志/时间记录，最终文件已被覆盖（实测）。run6 只做一次 QuickSave。

### 3.3 `?load=` 读档路径与落点（实测）

- **URL/路径：** run5 load#1 `Browse: Index.fuk?...?load=20`、`LoadMap: ..\Save\Save20.usa?Name=Player?...&load`（日志 711–712）；run5 load#2 `Browse: suburbs-3?...?load=20`、`LoadMap: ..\Save\Save20.usa?...&load`（879–880）；run6 `Browse: suburbs-3?...?load=20`、`LoadMap: ..\Save\Save20.usa?...&load`（731–732）。
- **对象结果：** 每次读档后目标包（`Package1` / `Package3` / `Package5`）生成全套新实例；`PostTravel(): Loaded a saved game (using the loaded GameState)`（run5 869/1036/1206；run6 889）。旧对象在后续扫描中变为含 `RF_Destroyed` 的 flags（§2.3/§2.4）。
- **读档后画面：** `run5_after_quickload.png`、`run5_after_load3.png`、`run6_after_quickload.png` 显示回到正常游戏画面（HUD/生命值显示，死亡覆盖层消失）。

---

## 4. 死亡与死亡回退/掉落观察（任务 3）

### 4.1 死亡覆盖层与死亡回退（实测）

| 运行 | 操作与时刻 | 观察 | 等级 |
|---|---|---|---|
| run5 | 先 `F5` 生成 Save20（14:56:13），随后 `K`（14:56:15） | 屏幕出现死亡覆盖层（`run5_death_overlay.png` / `run5_death_overlay2.png`：提示 “Press [LMB] to end it all or [RMB] to wuss out. Use wheel to zoom in and out.”） | 实测 |
| run5 | `K` 后约 28 秒内我方未发送输入 | 日志 705 `GameOverRestart is happening while Dead.`；随后 706–708 `LoadMostRecentGame(): Slot=20` → `LoadGame(): Slot=20` → `PreTravel`；709 `SendPlayerEx ... Accessed None 'Pawn'`；710 `discarded TheGameState`；711–712 `Browse Index.fuk?...?load=20` / `LoadMap Save20.usa?...&load`；guard=1 锚点 t=1323.59–1325.72；869 `Package1 PostTravel(): Loaded a saved game` | 实测（链路）；自动触发计时/条件 未验证 |
| run5 | 14:56:57 `F8` | 第二次读档：日志 874–880；guard=1 锚点 t=1337.99–1339.90；1036 `Package3 PostTravel(): Loaded a saved game` | 实测 |
| run5 | 15:04:56 `F8` | 第三次读档：日志 1041–1047 / 1206 `Package5 PostTravel(): Loaded a saved game`；gdb 已于 15:03:16 分离，锚点未捕获 | 日志实测 / 锚点未验证 |
| run6 | 先 `F5`（15:36:43→Save20 15:36:44），`K`（15:37:47） | 1.5s/4.5s 后截图 `run6_death_overlay.png` / `run6_death_overlay2.png` 显示死亡覆盖层（LMB/RMB/滚轮提示）；日志无 `GameOverRestart` 行（因未等待自动回退） | 实测 |
| run6 | 15:38:45 `F8`（死亡覆盖层仍在） | 日志 726–732 `LoadMostRecentGame(): Slot=20` → `LoadGame(): Slot=20` → `PreTravel` → `added GameState...` → `discarded TheGameState` → `Browse ...?load=20` → `LoadMap Save20.usa?...&load`；锚点 t=1909.85–1912.25（`TravelInfo_consume`、`GUARD_write_1`、`PostLoadGame_dispatch ecx=0x1000 GUARD=1`）；889 `Package1 PostTravel(): Loaded a saved game`；`run6_after_quickload.png` 显示恢复可玩画面，死亡覆盖层消失 | 实测 |

**关于死亡状态的证据边界：** `K` 后覆盖层出现且随后读档恢复（实测）；`K`→`Suicide`→`Died`→死亡状态的具体调用链未在本次做 gdb 断点逐级捕获（`推断`：按 P2Player 既有 exec 绑定/源码路径）。run5 的 `GameOverRestart is happening while Dead.` 为日志原文（实测），但“为何约 28 秒后自动触发”未定位定时器/条件（`未验证`）。

### 4.2 死亡掉落/库存守恒（未验证）

- **本步未观测到物品掉落，也未做库存/金钱/弹药前后清点对比。** run5/run6 的死亡测试关注死亡覆盖层与读档回退；没有在死亡前后记录 inventory 列表或地面拾取物，故**掉落行为与库存守恒均未验证（`未验证`）**。
- **静态源码边界（推断，非运行时证据）：**
  - `rebuild/Engine/Classes/GameInfo.uc:1151` `Killed(...)`，`:1176` 调用 `DiscardInventory(KilledPawn)`。
  - `rebuild/Postal2Game/Classes/P2GameInfo.uc:895` `DiscardInventory(Pawn Other)`：先调用 `pawncheck.DropArmorDead()`，然后遍历 inventory，对可投掷且有弹药的 `P2Weapon` 调用 `TossWeapon`/`TossThisInventory`，对 `P2PowerupInv` 调用 `TossThisInventory`，最后销毁 inventory 并清空 `Inventory/Weapon/SelectedItem`。
  - `rebuild/Postal2Game/Classes/P2Pawn.uc:1202` `DropArmorDead()` 函数体为 `// STUB`；`P2Pawn.uc:2576` `Died(...)` 有死亡处理但本次未做运行时断点追踪。
- **结论：** 源码表明死亡掉落在脚本层有设计路径，但 rebuild 的 `DropArmorDead` 是 STUB，且本步未实测到掉落/守恒，因此只能报告**未验证**，不能写成“已确认掉落”或“守恒”。

---

## 5. 显示、焦点、坐标与旋转 Troubleshooting（实测）

### 5.1 显示配置前后对比（未调显示）

| 项 | 运行前 / 运行中口径 | 运行结束后（`runtime/logs/step6_run6_final_state.log`） | 是否改动 |
|---|---|---|---|
| 屏幕/根窗口 | 1024×1280 竖屏（root 1024×1280） | `Screen 0 ... current 1024 x 1280`；`xwininfo -root` Width 1024 Height 1280 | **否** |
| xrandr 输出模式 | `DisplayPort-0 connected primary 1024x1280+0+0 right`，当前星号模式 `1280x1024_60.00` 旋转 right | 同一输出、同一模式/旋转（`DisplayPort-0 connected primary 1024x1280+0+0 right`，`1280x1024_60.00 59.89*`） | **否**（全程只读查询，没有执行 xrandr 设置/旋转命令） |
| 游戏窗口 | `0x01800017`（25165847）标题 `POSTAL 2`，1024×1280+0+0 | 进程已退出，窗口销毁（`xwininfo` Bad Drawable；`wmctrl -l` 无 POSTAL 2 窗口） | 随进程退出 |
| 窗口置顶提示 | 输入期间临时 `wmctrl -i -r 0x01800017 -b add,above` | 仅作用于该窗口窗口属性；窗口销毁后自动消失，`wmctrl -l` 无残留 | 可逆、已随窗口清除 |
| 截图口径 | 根窗口 1024×1280 截图；GL 帧缓冲位于底部 768px（y=512..1280），顶部 512px 为残留 tiling | 本报告截图均按 `(0,512,1024,1280)` 裁剪 | 仅裁剪截图，非显示改动 |

### 5.2 焦点/按键错投与恢复记录（如实记录）

- **焦点被抢（run6 菜单阶段一次）：** OpenCode 桌面窗口覆盖游戏窗口时，一次 `Down` 键被发到非游戏窗口；截图 diff 显示菜单区未出现预期变化（`r6_m1` vs `r6_m0`）并发现遮挡。处理：`wmctrl -i -a 0x01800017` + `add,above`，等待后核对 `xdotool getwindowfocus getwindowname` = `POSTAL 2`，重新截图确认仍处主菜单后再继续导航。之后每次多键序列前均先做焦点核对。
- **窗口过渡期尺寸异常：** 场景/菜单切换时窗口曾短暂变为 1024×768（unmap/重映射）；`wmctrl -i -a 0x01800017` 重新激活后恢复 1024×1280 viewable；截图前检查 `xwininfo -id 25165847` 的 `Map State`/`Width`/`Height`。
- **旋转/坐标注意点：** 物理屏为竖屏（1024×1280，xrandr `right` 旋转）；游戏窗口位于 `+0+0`，无窗口偏移；根截图坐标 y=512 起才是当前 GL 帧（顶部为旧 tiling 残影），因此所有判断均在底部 768px 裁剪图上进行。游戏内鼠标指针未用于导航（仅键盘 xdotool key），避免坐标/旋转带来的指针偏差。
- **按键注入限制：** 仅用 `xdotool key`（XTest）；出现“Space 未关闭 day-start 地图画面、Return 可关闭”这类游戏内按键差异均以截图验证为准（实测），未改键位配置。

---

## 6. 铁律遵守核查（实测）

| 铁律 | 遵守情况 | 证据 |
|---|---|---|
| `game/` 本体只读，只在副本跑 | **遵守** | 全程工作目录 `runtime/gamecopy/System`；`git status --short game/` 为空；`find game -type f \| wc -l` = 1151（与第 5 步 1151 一致） |
| gdb 只观察，不改逻辑/不写内存补丁 | **遵守** | 仅断点命中计数、寄存器读取、对象内存读取/扫描；无 set 内存/补丁；run5 `SIGINT` 后正常 detach，run6 inferior 正常退出（`step6_run5_gdb_out.log`/`step6_run6_gdb_out.log`） |
| `.usa` 只允许存在性/大小/时间/哈希/复制；未解析内容 | **遵守** | 仅 `stat`/`sha256sum`/`cp` 到 `runtime/evidence/step6/*.usa.bak`；未打开/解析 `.usa` 内部数据 |
| 除批准的 xdotool 外不引入新工具 | **遵守** | xdotool 3.20160805.1 + libxdo3 自解包于 `/tmp/opencode/step6/deb/xtd`，未 root 安装；其余 gdb/wmctrl/xwininfo/xrandr 为环境既有 |
| 显示变更前后记录且可逆 | **遵守** | 未改 xrandr 模式/旋转；前后均 1024×1280（`step6_run6_final_state.log`）；仅临时窗口级 `above` 提示，随窗口销毁消失 |
| 证据分级与失败/歧义如实报告 | **遵守** | 全文 `实测`/`推断`/`未验证` 标注；焦点错投、run5 load#1 `Accessed None 'Pawn'`、run5 load#3 锚点缺失、死亡掉落未验证均如实列出 |
| 运行日志留 `runtime/` | **遵守** | 本文 §8 全部归档；`.usa` 内容未解析 |

---

## 7. 第 5 步「未验证/须运行时」目标关闭对照

| 第 5 步目标 | 本步结果 | 等级 |
|---|---|---|
| 旅行回调全链（SetClientTravel→ExportTravel→Browse→LoadMap→oldPC 销毁→SpawnPlayActor→TravelInfo 消费） | **已实机观测**：run5 13 锚点全链（含 BP 循环 4111/4111/4111/4109）；run6 9 锚点带寄存器与对象扫描复现 | 实测 |
| GUR-061 旅行前后指针同一性 | **已实机观测并判定：不保持**——旧 `Startup.AWGameState0`/`AWPostalDude0` 不被复用；目的地 `suburbs-3` 新实例；旧对象 flags 含 `RF_Destroyed`；载体经 inventory/按类查找恢复 | 实测（现象）+ 推断（脚本机制） |
| guard=1 路径 + PostLoadGame 实际派发 | **已实机观测**：run5 两次读档 + run6 一次读档，`TravelInfo_consume` + `GUARD_write_1` + `PostLoadGame_dispatch GUARD=1`；与 guard=0 旅行（无 consume、GUARD_write_0、GUARD=0）形成对照 | 实测 |
| GameState struct travel / ExportTravel 导出集 | **部分关闭**：run6 直接观测 `ExportTravel` 被调用 2 次，入参分别为 `Startup.AWPostalDude0` 与 `Startup.AWGameState0`（与日志 441–442 两行 `Exporting travelling actor` 对应）；导出集**对象数=2**（观测）；导出文本/序列化内容未解析 | 实测（调用/对象数）+ 未验证（内容） |
| 存档/读档（`.usa`） | **已实机观测**：Save20/21 在 `~/.lgp/postal2/Save/` 生成，大小/mtime/sha256 记录；`?load=20` → `LoadMap ..\Save\Save20.usa?...&load` → guard=1 → 新包实例 → 可玩画面 | 实测（存在性/落点/链路）；内容解析 未验证（须另行授权） |
| 死亡/掉落目标 | **部分观测**：死亡覆盖层、run5 `GameOverRestart is happening while Dead.` 自动回退、run6 `F8` 从死亡覆盖层读档恢复均观测；**掉落与库存守恒未验证** | 实测（覆盖层/回退）+ 未验证（掉落/守恒） |
| 第 5 步其他项（EXEC= 语法、位置参数覆盖、ConsoleKey 键值等） | 非本步目标，未重新测试；维持第 5 步结论/未验证状态 | — |

---

## 8. 交付物清单

- **报告：** `runtime/RUNTIME_TRAVEL_LIVE_REPORT.md`（本文件）
- **完整游戏日志：**
  - `runtime/evidence/step6/Postal2_run5_full.log`（1467 行，含 `Log file closed, Mon Dec 21 15:06:27 2026`）
  - `runtime/evidence/step6/Postal2_run5_stdout.log`（1198 行）
  - `runtime/evidence/step6/Postal2_run6_full.log`（1146 行，含 `Log file closed, Mon Dec 21 16:33:52 2026`）
  - `runtime/evidence/step6/Postal2_run6_stdout.log`（1136 行）
- **gdb 锚点/指针日志与脚本：**
  - `runtime/logs/step6_run5_anchors.log`（16,479 行；含 TOTALS：BP1-3 各 4111、BP4 4109）
  - `runtime/logs/step6_anchor_script.gdb`、`runtime/logs/step6_run5_gdb_out.log`
  - `runtime/logs/step6_run5_objscan.log`、`runtime/logs/step6_objscan_script.gdb`
  - `runtime/logs/step6_run6_observe.log`（61 行）、`runtime/logs/step6_run6_ptr_observe.gdb`
  - `runtime/logs/step6_run6_gdb_out.log`（inferior exited normally）、`runtime/logs/step6_run6_final_state.log`
- **存档副本（仅复制，未解析）：**
  - `runtime/evidence/step6/Save20_run5.usa.bak`（16,275,719 bytes）
  - `runtime/evidence/step6/Save21_run5.usa.bak`（16,276,855 bytes）
  - `runtime/evidence/step6/Save20_run6.usa.bak`（16,323,110 bytes）
  - `runtime/evidence/step6/Save21_run6.usa.bak`（16,325,887 bytes）
  - 既有 `Save21.usa.bak`（run1）保留
- **截图（底部 768px 裁剪）：**
  - run5：`run5_map_paradise.png`、`run5_gameplay_daystart.png`、`run5_death_overlay.png`、`run5_death_overlay2.png`、`run5_after_quickload.png`、`run5_after_load3.png`
  - run6：`run6_select_mode.png`、`run6_settings.png`、`run6_howto_play.png`、`run6_daystart.png`、`run6_gameplay_autosave.png`、`run6_quicksave.png`、`run6_death_overlay.png`、`run6_death_overlay2.png`、`run6_after_quickload.png`
- **同日早期启动预试日志（随本步归档）：** `runtime/logs/step6_launch.log`、`step6_game.log`、`step6_game2.log`、`step6_live.log`、`step6_run.log`；`runtime/evidence/step6/Postal2_run1.log`、`Postal2.ini.bak`、`SavedGameInfo.ini.bak` 等既有文件保留。
- **分支：** `rebuild/stp-ucc-trial`；基线 head `f82e4061c2703e3c5df8daed588fef7f53a66c9b`（第 5 步）。

---

## 9. 未验证项清单（诚实声明）

- **死亡掉落与库存/金钱/弹药守恒**：本步未做物品清点与地面拾取观察；`DropArmorDead` 在 rebuild 源码为 STUB；`DiscardInventory` 掉落路径仅静态源码（`未验证`）。
- **run5 load#3（15:04:56）锚点**：gdb 已于 15:03:16 分离，仅日志与 UObject 扫描可见（锚点级 `未验证`）。
- **run5 GameOverRestart 自动触发的计时/条件**：只观察到 `K` 后约 28s 无输入自动出现日志行并读档（触发条件与计时器 `未验证`）。
- **run5 load#1 `Accessed None 'Pawn'` 与缺少 `added GameState` 行的原因**：未做寄存器/调用栈追踪（`未验证`）。
- **`.usa` 文件内容/格式/字段**：按授权边界未解析（`未验证`，须另行授权）。
- **`ExportTravel` 导出文本内容/对象字段**：只观测了调用次数与入参对象指针（内容 `未验证`）。
- **GUR-061 的 `UPendingLevel` 网络 pending 分支与 `__NFUN_272__` ELF 注册**：本步为本地旅行/读档路径，未覆盖网络 pending 路径（维持静态边界，`未验证`）。
- **`Package1.*` 在 run5 后段扫描中消失的回收时机**：仅观察到扫描时不在 `GObjObjects`，具体 GC/清理机制未追踪（`未验证`）。
- **第 5 步遗留的 EXEC= 资产导入完整语法、位置参数地图覆盖、ConsoleKey 键值**：非本步范围，未重测。

---

## 10. 结论

1. **旅行全链已实机闭环（实测）**：xdotool 驱动菜单→New Game→Start 进入 `suburbs-3`，run5 捕获 13 个锚点全序列（含 BP 循环 4111/4111/4111/4109），run6 以 9 锚点 + 寄存器/对象扫描复现。新游戏旅行走 **guard=0**（`GUARD_write_0` + `PostLoadGame_dispatch GUARD=0`，无 `TravelInfo_consume`）。
2. **GUR-061 跨旅行指针不保持（实测）**：`ExportTravel` 携带旧 `Startup.AWPostalDude0` @0x22f74aa0 与 `Startup.AWGameState0` @0x2304e290；到达后 `suburbs-3.AWPostalDude1` @0x4ecb2190、`suburbs-3.AWGameState1` @0x4ed5b900 为新实例，旧对象 flags 转为含 `RF_Destroyed` 的 `0xc280…`；日志 `got GameState from player inventory` 与指针证据一致——恢复依靠脚本层 inventory 载体/按类查找，而非 native 指针恒等。
3. **读档路径 guard=1 已有多例实测**：run5 死亡自动回退与 `F8` 两次读档、run6 `F8` 读档均出现 `TravelInfo_consume` → `GUARD_write_1` → `PostLoadGame_dispatch GUARD=1`，目标包重新实例化 `PackageN.*`，`PostTravel(): Loaded a saved game (using the loaded GameState)`。
4. **存档生成与落点已实测**：`Save21.usa`（autosave）与 `Save20.usa`（QuickSave）落点 `~/.lgp/postal2/Save/`，两轮运行的大小/mtime/sha256 已归档；`.usa` 内容未解析。
5. **死亡覆盖层与回退/读档已观测**：run5 `K` 后覆盖层 + 约 28s 无输入 `GameOverRestart is happening while Dead.` 自动读档；run6 `K` 后覆盖层 + `F8` 读档恢复可玩画面；**死亡掉落与库存守恒仍未验证**，不能写成已确认。
6. **铁律全守**：`game/` 1151 文件未动、全部运行副本、gdb 仅观察、`.usa` 未解析、未调显示（前后均 1024×1280，仅临时窗口级置顶提示且随窗口清除）、xdotool 为唯一新增输入工具（`/tmp` 自解包无 root 安装）。

---

**报告结束。**
