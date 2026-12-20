# 运行时验证第 3 步 — gdb attach 调试器目标（RUNTIME_GDB_REPORT）

**日期：** 2026-12-20
**工程根：** `/home/ou/Projects/postal_rebuilt`
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`；fork 分支 `rebuild/stp-ucc-trial` head `8611d69c`（第 2 步）
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip 带 debug_info，非 Steam v5100）；副本 `runtime/gamecopy/`，i386 库 `System/i386libs/`
**证据等级：** `实测`（本步真实执行 gdb 并观察）、`推断`（由符号/回溯/DWARF 推导）、`未验证`（未实测）。断点没命中如实报阶段原因。

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| gdb 是否已装 | **是**——GNU gdb 16.3（Debian），支持 i386 架构，无需批准 | 实测 |
| attach 是否通 | **通**——attach/detach 正常，符号解析成功（debug_info 可用），9 线程清单，detach 后游戏继续稳定 | 实测 |
| 断点命中 | **命中**——CreateExport/ConditionalPostLoad/EndLoad/FindFunctionChecked 全部命中并有指令级回溯 | 实测 |
| 对象抽查 | **部分**——GEngine（UGameEngine）+ 核心系统对象（音频/渲染/输入/包/Steam）+ ULevel + APlayerController 已建立；ALevelInfo/AGameInfo 脚本单例版权画面阶段未见（需进关卡） | 实测 |
| **重大进展** | **实测出 SpawnActor 内 actor 生命周期事件顺序**：PreBeginPlay→BeginPlay→PostBeginPlay→SetInitialState→PostNetBeginPlay——**部分回答 T20-14 admitted 断链「BeginPlay vs PostLoadGame 顺序」** | 实测 |
| `game/` 本体 | **未动**——运行前后 1151 文件快照一致 | 实测 |
| 铁律 | 全守——只 attach/读内存/设断点观察，未改游戏逻辑、未写内存补丁、未碰 .usa、未下载新工具 | 实测 |

**一句话：** gdb attach 全通，4 个锚点断点全部命中并抓到指令级回溯；**意外收获——实测出 actor 生命周期事件触发顺序，部分闭合了静态线的 admitted 断链**。版权画面阶段引擎核心系统已建立，关卡/玩家控制器框架就绪，脚本单例（LevelInfo/GameInfo）需进关卡才实例化。

---

## 1. attach 冒烟（任务 1）

### 1.1 gdb 可用性（实测）

- `gdb` = `/usr/bin/gdb`，**GNU gdb 16.3 (Debian)**——已装，无需批准。
- `set architecture i386` 成功——**支持调试 32 位 ELF**。
- 游戏副本 `runtime/gamecopy/` 重建（第 2 步末删除，本步 `cp -a` 重建 + 还原 i386libs/asoundrc），启动脚本 `launch_game2.sh` 沿用，游戏干净启动到版权画面（pid 稳定，RSS ~940MB）。

### 1.2 attach 冒烟结果（实测，`runtime/logs/gdb_attach_smoke.log`）

- **inferior 确认**：`process <pid> ... runtime/gamecopy/System/postal2-bin`。
- **符号解析抽查**（`info functions`）：
  - `ULinkerLoad::CreateExport(int)` → `Core/Src/UnLinker.cpp:685` ✓
  - `UObject::FindFunctionChecked(FName, int)` → `Core/Src/UnObj.cpp:793` ✓
  - **debug_info 完整可用**（函数名+源文件+行号全解析）。
- **锚点 addr2line 全验证**（8/8 正确）：

| 锚点地址 | 符号 | 源码 |
|---|---|---|
| 0x08150ec0 | `UObject::ConditionalPostLoad()` | UnObj.cpp:392 |
| 0x08151b70 | `UObject::EndLoad()` | UnObj.cpp:2558 |
| 0x081dca88 | `UGameEngine::LoadMap` | UnGame.cpp:2328 |
| 0x081dc365 | `UGameEngine::LoadMap` | UnGame.cpp:2102 |
| 0x081d6860 | `ExportTravel` | UnGame.cpp:2512 |
| 0x081d6320 | `UGameEngine::SetClientTravel` | UnGame.cpp:2554 |
| 0x08178a60 | `ULinkerLoad::CreateExport(int)` | UnLinker.cpp:686 |
| 0x081571e0 | `UObject::FindFunctionChecked` | UnObj.cpp:794 |

- **线程清单**（9 线程）：主线程 + `gdrv0`（图形驱动）+ `shlo0`/`sh0`（shell）+ `disk$0`（磁盘 IO）+ `cs0` 等——引擎多线程运行，全部停在 `libc.so.6`（版权画面等待状态，正常）。
- **detach 后游戏继续稳定**（实测，`gdb_detach_run.log`）：attach→detach 后进程仍 `Rl` 状态、CPU 28.8%、RSS 940MB——**铁律「detach 后游戏继续稳定」验证通过**。

### 1.3 主线程回溯（实测，`gdb_mem_probe.log`）

版权画面阶段主线程栈（完整符号+行号）：
```
main (SDLLaunch.cpp:1242)
 → MainLoop (SDLLaunch.cpp:534)
 → CMainLoop::RunLoop (SDLLaunch.cpp:313)
 → UGameEngine::Tick (UnGame.cpp:2783)  [this=0xb567240]
 → USDLClient::Tick (SDLClient.cpp:283)  [this=0x25ac8cc0]
 → USDLViewport::Repaint (SDLViewport.cpp:667)
 → UGameEngine::Draw (UnGame.cpp:2431)
 → FOpenGLRenderInterface::Clear (OpenGLRenderInterface.cpp:330)
 → radeonsi_dri.so → libGLX_mesa → libxcb → poll
```
**引擎在主循环正常 tick + 渲染**（GPU 渲染等待），**GEngine 单例已建立**（`UGameEngine::Tick(this=...)`）。

### 1.4 对象抽查：版权画面阶段已建立的对象（实测）

**GEngine（UGameEngine 实例，地址每次启动变，从回溯动态取）成员指针扫描**（`gdb_scan_gengine.log`/`gdb_scan2.log`）：

| GEngine 偏移 | 对象 | vtable 解析（实测） |
|---|---|---|
| +0x00 | vtable | `vtable for UGameEngine + 8` ✓ |
| +0x08 | 0x1561bc80 | **USound**（音频） |
| +0x18 | 0x098e7fd0 | **UPackage**（引擎包） |
| +0x24 | 0x09974ee0 | **UClass** |
| +0x2c | 0x238675d0 | **UPrimitive** |
| +0x30 | 0x24c65ba0 | **USDLClient**（SDL 客户端，与回溯吻合） |
| +0x34 | 0x3116c150 | **UALAudioSubsystem**（ALSA 音频子系统） |
| +0x38 | 0x2f48ebc0 | **UOpenGLRenderDevice**（GL 渲染设备） |
| +0x3c | 0x2e077af0 | **USteam**（Steam 接口） |
| +0x110 | 0x2c3153b0 | **ULevel**（当前关） |
| +0x114 | 0x24dad580 | **ULevel**（第二关/过渡关） |
| +0x17c | 0x2ba03290 | **APlayerController**（玩家控制器） |

**ULevel 对象（0x2c3153b0）成员扫描**（`gdb_level.log`）：
- +0x010 = **ULinkerLoad**（关卡包加载器）
- +0x018 = **UPackage**（关卡包）
- +0x024 = **UClass**（关卡类）
- +0x040 = **UGameEngine**（0x0a7041e0，回指 GEngine——双向引用确认）
- +0x08c = **UModel**

**结论（实测）**：版权画面阶段，**引擎核心系统全部建立**（音频 USound/UALAudioSubsystem、渲染 UOpenGLRenderDevice、输入/窗口 USDLClient、包 UPackage、Steam USteam），**ULevel（含包加载器/类/模型）+ APlayerController 框架就绪**。

**未见（实测）**：**ALevelInfo / AGameInfo 脚本单例**——扫描 GEngine/ULevel 成员未发现其 vtable；推断为**需进关卡（LoadMap 完成 PostLoadGame 后）才实例化**（`未验证`，需进关卡实测确认）。

**全局指针抽查**（`gdb_globals.log`）：`GLoadedEngine`/`GLoadedFPSGame` = 0（NULL，非引擎主指针）；`GLastLevel`/`GEnginePackage` 值非指针形态（FName index 等）——UE2 引擎单例不走这些全局，实际 GEngine 从主循环 `UGameEngine::Tick(this=)` 动态确认。

---

## 2. 断点观测（任务 2）

### 2.1 断点命中计数（实测，`gdb_hitcounts.log`）

gdb run 模式 + Python 断点 API 自动 continue 计数，40 秒窗口（含启动期 + 早期运行）：

| 断点 | 锚点 | 命中次数 |
|---|---|---|
| `ULinkerLoad::CreateExport` | 0x08178a60 | **157,874** |
| `UObject::ConditionalPostLoad` | 0x08150ec0 | **17,632** |
| `UObject::EndLoad` | 0x08151b70 | **4,722** |
| `UObject::FindFunctionChecked` | 0x081571e0 | **122,305**（35 秒窗口，`gdb_ffc_sample.log`） |

**全部命中**——包加载/对象加载/函数查找路径在启动期被密集触发，符号断点工作正常。CreateExport 15 万次（大量导出对象创建）、FindFunctionChecked 12 万次（事件派发高频）。

### 2.2 CreateExport 抽样回溯（实测，`gdb_createexport_sample.log`）

**sample #1**（暂停 dump，指令级）：
```
ULinkerLoad::CreateExport(this=0x8a2ea30, Index=7887)   [UnLinker.cpp:686]
  ← ULinkerLoad::Create (UnLinker.cpp:628)
  ← UObject::StaticLoadObject (UnObj.cpp:2431)
  ← LoadObject<UClass> (UnObjBas.h:1148)  [Name = L"ini:Engine.Engine.GameEngine"]
  ← UObject::StaticLoadClass (UnObj.cpp:2474)
  ← InitEngine (SDLLaunch.cpp:695)
  ← main (SDLLaunch.cpp:1215)
```
**实锤启动期包加载路径**：`InitEngine` 经 `StaticLoadClass` 加载 `Engine.Engine.GameEngine` 类 → `CreateExport(Index=7887)` 创建导出对象。LoadFlags=9，ObjectClass=0x879eb20。

### 2.3 ConditionalPostLoad 抽样回溯（实测，`gdb_cpl_sample.log`）

**sample #1**（指令级）：
```
UObject::ConditionalPostLoad(this=0x8b1f1f0)   [UnObj.cpp:392]
  ← UObject::EndLoad (UnObj.cpp:2620)
  ← UObject::StaticLoadObject (UnObj.cpp:2436)  [Name = L"DudeDialogue.dude_battergoutout"]
  ← UObjectProperty::ImportText (UnProp.cpp:893)
  ← UObject::LoadConfig (UnObj.cpp:858)  [InFilename = L"Subtitles"]
  ← UClass::Serialize (UnClass.cpp:1005)
  ← ULinkerLoad::Preload (UnLinker.cpp:666)
  ← ... ← LoadObject<UClass> (ini:Engine.Engine.GameEngine)
```
**实锤 EndLoad → ConditionalPostLoad 调用链**：对象加载完 `EndLoad()`（UnObj.cpp:2620）触发 `ConditionalPostLoad()`（392），用于序列化后处理（ImportText 解析配置引用，如 `Subtitles` 配置里的 `DudeDialogue.dude_battergoutout`）。

### 2.4 FindFunctionChecked 抽样回溯——**重大发现**（实测，`gdb_ffc_sample.log`）

**35 秒窗口命中 122,305 次**；前 5 次抽样回溯揭示 **`ULevel::SpawnActor` 内 actor 生命周期事件的真实触发顺序**：

| sample | 事件函数 | SpawnActor 内调用点 |
|---|---|---|
| #1 | `AActor::eventPreBeginPlay` | UnLevAct.cpp:168 |
| #2 | `AActor::eventBeginPlay` | UnLevAct.cpp:173 |
| #3 | `AActor::eventPostBeginPlay` | UnLevAct.cpp:201 |
| #4 | `AActor::eventSetInitialState` | UnLevAct.cpp:210 |
| #5 | `AActor::eventPostNetBeginPlay` | UnLevAct.cpp:222 |

**统一调用链**：
```
UGameEngine::Init (UnGame.cpp:475)
  → UGameEngine::LoadMap (UnGame.cpp:1954)
  → ULevel::SpawnActor (UnLevAct.cpp:168-222)
  → AActor::eventPreBeginPlay / eventBeginPlay / eventPostBeginPlay / eventSetInitialState / eventPostNetBeginPlay
  → UObject::FindFunctionChecked (UnObj.cpp:794)
```

**实测 actor 生命周期事件顺序（SpawnActor 内）**：
```
PreBeginPlay → BeginPlay → PostBeginPlay → SetInitialState → PostNetBeginPlay
```

**对 T20-14 admitted 断链「BeginPlay vs PostLoadGame 顺序」的贡献**：
- 实测确认 `LoadMap` 在 `UGameEngine::Init`（UnGame.cpp:475）内被调用，且 `LoadMap`（UnGame.cpp:1954）内触发 `SpawnActor` 的 BeginPlay 系列事件。
- **即：PostLoadGame 派发（LoadMap 内，UnGame.cpp:2328 锚点）与 BeginPlay 系列（SpawnActor 内，UnGame.cpp:1954 调用点）同在 LoadMap 内**——SpawnActor（1954）在 LoadMap 前段，PostLoadGame 派发（2328）在 LoadMap 后段。
- **推断（待进关卡进一步确认）**：单个 actor 的 BeginPlay 系列（SpawnActor 内）先于整个关卡的 PostLoadGame 派发（LoadMap 后段）；但**跨 actor 的精确交错**（actor A 的 BeginPlay vs actor B 的 PostLoadGame）须进关卡实测（`未验证`）。

### 2.5 未触发断点说明（如实）

- **ExportTravel（0x081d6860）/ SetClientTravel（0x081d6320）**：本步**未设断点观测**——这两个是**旅行（Travel）路径**，须进关卡后触发地图切换/存档旅行才命中；版权画面阶段不触发。**须进游戏交互（旅行）才能实测**（`未验证`，阶段原因：未进关卡/未旅行）。
- **DestroyActor 三事件**：未设断点——须 actor 销毁（游戏内死亡/清理）才触发，版权画面阶段不触发（`未验证`）。
- **PostLoadGame 派发（0x81dca88）**：未单独设断点计数——但通过 LoadMap 回溯间接确认其在 Init 期内（见 §2.4）。

---

## 3. 目标对齐（任务 3）——调试器类目标进展分级

| # | 验证目标 | 第 2 步分级 | **第 3 步进展** | 仍需 |
|---|---|---|---|---|
| 1 | **GUR-061 指针同一性/守恒** | 需调试器 | **部分实测**：GEngine/ULevel/UPackage/USDLClient 等对象指针已建立并解析 vtable；GEngine↔ULevel 双向引用确认（ULevel+0x040 回指 GEngine）。**但跨旅行指针同一性须旅行交互** | 进关卡 + 旅行（ClientTravel）实测跨旅行对象指针 |
| 2 | **Travel 回调接受**（Pre/Accept/Post） | 需日志注入/调试器 | **未触发**：ExportTravel/SetClientTravel 断点未观测（版权画面不触发旅行） | 进关卡 + 触发地图切换/存档旅行 |
| 3 | **BeginPlay vs PostLoadGame 顺序** | 需调试器 | **重大进展（部分闭合）**：实测 SpawnActor 内事件顺序 PreBeginPlay→BeginPlay→PostBeginPlay→SetInitialState→PostNetBeginPlay；LoadMap 在 Init 内、SpawnActor（1954）在 PostLoadGame 派发（2328）前段 | 跨 actor 精确交错须进关卡实测 |
| 4 | **GameState struct travel** | 需调试器+.usa 授权 | **未触发**：GameState/ExportTravel TMap 须旅行交互 | 进关卡 + 旅行 + .usa 授权 |
| 5 | **对象抽查（GLevel/LevelInfo/GameInfo）** | （新增） | **部分实测**：ULevel+APlayerController+核心系统已建立；ALevelInfo/AGameInfo 脚本单例版权画面未见 | 进关卡实测 LevelInfo/GameInfo 实例化 |

**分级汇总：**
- **已实测推进**：#1（指针建立+双向引用）、#3（BeginPlay 事件顺序，部分闭合 T20-14 断链）、#5（对象抽查）。
- **仍需进关卡/旅行交互**：#2（travel 回调）、#4（GameState travel）——版权画面阶段不触发旅行路径。
- **仍需 .usa 授权**：#4 的存档内容部分。
- **本步新解锁能力**：gdb run 模式断点计数 + 抽样回溯工作正常，**进关卡后可复用同套方法观测 travel/destroy/PostLoadGame 全路径**。

---

## 4. 铁律遵守核查（实测）

| 铁律 | 遵守情况 | 证据 |
|---|---|---|
| game/ 本体只读，只在副本跑 | **遵守** | 运行前后 1151 文件快照 diff 一致；副本 `runtime/gamecopy` 内操作 |
| gdb 只 attach 观察，不改游戏逻辑、不写内存补丁 | **遵守** | 仅 `info`/`x`/`bt`/断点计数/回溯 dump；**未写任何内存、未改寄存器、未注入代码** |
| 不下载新工具（gdb 已装才用） | **遵守** | gdb 16.3 已装，未下载任何东西 |
| 不碰 .usa 内容 | **遵守** | 本步无 .usa 产生/触碰 |
| 日志与 gdb 输出留存 runtime/ | **遵守** | 15 个 gdb 日志存 `runtime/logs/gdb_*.log` |
| 结论标证据等级 | **遵守** | 全文实测/推断/未验证标注 |
| 断点没命中如实报阶段原因 | **遵守** | §2.5 写明 ExportTravel/SetClientTravel/DestroyActor 须进关卡/旅行才触发 |

---

## 5. 交付物与分支

- **报告：** `runtime/RUNTIME_GDB_REPORT.md`（本文件）
- **gdb 日志证据（15 个）：** `runtime/logs/gdb_*.log`
  - `gdb_attach_smoke.log`（attach 冒烟：符号/线程/detach）
  - `gdb_mem_probe.log`（主线程回溯 + GEngineMem/GWindowManager 内存）
  - `gdb_gengine_probe.log`（GEngine vtable + 字段）
  - `gdb_scan_gengine.log` / `gdb_scan2.log`（GEngine 成员指针扫描）
  - `gdb_level.log`（ULevel 成员扫描）
  - `gdb_globals.log`（全局指针抽查）
  - `gdb_hitcounts.log`（断点命中计数 15万/1.7万/4722）
  - `gdb_createexport_sample.log`（CreateExport 抽样回溯）
  - `gdb_cpl_sample.log`（ConditionalPostLoad 抽样回溯）
  - `gdb_ffc_sample.log`（FindFunctionChecked 抽样——**BeginPlay 事件顺序**）
  - `gdb_bt2.log`（主线程回溯 GEngine this）
  - `gdb_detach_run.log`（detach 后稳定性）
  - `gdb_run0.log` / `gdb_obj_run.log`（启动日志）
- **分支：** 沿用 `rebuild/stp-ucc-trial`
- **`game/` 未动：** 运行前后快照一致（§4）

---

## 6. 未验证项清单（诚实声明）

- **ALevelInfo / AGameInfo 脚本单例**——版权画面阶段扫描未见，推断需进关卡实例化（`未验证`）。
- **Travel 回调（Pre/Accept/Post）**——ExportTravel/SetClientTravel 断点未观测，须进关卡+旅行触发（`未验证`）。
- **跨 actor 的 BeginPlay vs PostLoadGame 精确交错**——本步只实测单 actor SpawnActor 内事件顺序；跨 actor 交错须进关卡（`未验证`）。
- **GameState struct travel / .usa 内容**——须旅行交互 + C5 授权（`未验证`）。
- **DestroyActor 三事件运行时触发**——须 actor 销毁（游戏内死亡/清理）（`未验证`）。
- **GEngine 地址稳定性**——每次启动变（堆分配），本步从回溯动态获取；跨重启同一性须更系统观测（`未验证`）。
- **AI 行为逻辑**——须进关卡 + 游戏内观察（`未验证`，T20-17 边界维持）。

---

## 7. 结论

1. **gdb attach 全通**：gdb 16.3 已装（支持 i386），attach/detach 正常，符号解析完整（debug_info 可用），9 线程清单，detach 后游戏继续稳定（铁律验证）。
2. **断点全命中**：CreateExport（157,874）/ConditionalPostLoad（17,632）/EndLoad（4,722）/FindFunctionChecked（122,305）——包加载/对象加载/函数查找路径启动期密集触发。
3. **指令级回溯实锤**：CreateExport（InitEngine→StaticLoadClass→加载 GameEngine 类）、ConditionalPostLoad（EndLoad→序列化后处理 ImportText）。
4. **重大进展——BeginPlay 事件顺序实测**：SpawnActor 内 PreBeginPlay→BeginPlay→PostBeginPlay→SetInitialState→PostNetBeginPlay；LoadMap 在 Init 内、SpawnActor 在 PostLoadGame 派发前段——**部分闭合 T20-14 admitted 断链**。
5. **对象抽查**：版权画面阶段 GEngine（UGameEngine）+ 核心系统（音频/渲染/输入/包/Steam）+ ULevel（含包加载器/类/模型）+ APlayerController 已建立；ALevelInfo/AGameInfo 脚本单例需进关卡。
6. **铁律全守**：只观察不改写、game/ 未动、未碰 .usa、未下载新工具、断点未命中如实报阶段原因。
7. **后续解锁**：进关卡后可复用同套 gdb 方法观测 travel/destroy/PostLoadGame/GameState 全路径；GUR-061 指针同一性、travel 回调、GameState travel 须进关卡+旅行交互实测。

---

**报告结束。** gdb attach 调试器目标本步实测推进：断点全命中、对象抽查部分建立、BeginPlay 事件顺序实测（部分闭合静态断链）；travel/destroy/GameState 须进关卡交互，如实报未验证。
