# POSTAL 2 可编译源码重构 — 试点报告

**日期：** 2026-12-15  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`（任务书中的 `/agent_data/Projects/postal_rebuilt` 在本机不存在）  
**HEAD：** `412d96fa0c2ea7efc1458d2e516e82ee14ae960c`  
**分支：** `rebuild/postal2game-pilot`  
**任务：** Postal2Game 编译器盘点（步骤 0–1）  

> 结论：**编译器无**。按任务书步骤 1「若确认无编译器：停」的要求，本试点在编译器盘点后停止；未做步骤 2 对账，未做步骤 3 编译试验（**未编译**）。

---

## 0. 开工核验

```text
$ git log -1 --format='%H %s'
412d96fa0c2ea7efc1458d2e516e82ee14ae960c GUR-061: close Q1b statically with evidence and acceptance package

$ git branch --show-current
rebuild/postal2game-pilot
```

- `git log -1` 为 `412d96f`，与任务书要求一致。
- 已从 `main` 新建并切换到 `rebuild/postal2game-pilot` 分支；所有产出只在本分支。

---

## 1. 编译器盘点

### 1.1 按任务书执行的三组命令及原始输出

#### 命令 1：`find game -iname 'ucc*' -o -iname 'PostED*' -o -iname 'UnrealEd*' | head -50`

```text
game/POSTAL 2/Paradise Lost/System/UnrealEd.int
game/POSTAL 2/StaticMeshes/PostEdMeshes.usx
game/POSTAL 2/System/UnrealEd.int
game/POSTAL 2/System/UnrealEd.u
game/POSTAL 2/Textures/PostEd.utx
```

结论：命中项均为 `.int` / `.u` / `.usx` / `.utx` 数据文件或配置，无 `ucc*`，无 `PostED*` 可执行文件（`PostEdMeshes.usx`、`PostEd.utx` 为资源包）。

#### 命令 2：`ls game/"POSTAL 2"/System/ | head -80`

```text
AIPack.u
AWEffects.u
AWGame.u
AWInventory.u
AWPawns.u
AWPStuffToo.u
AWPStuff.u
AWShell.u
AWWrapGame.u
BaseFX.u
BasePeople.u
Core.int
Core.u
Default.ini
DefUser.ini
Editor.int
Editor.u
EDStuff.u
Engine.int
Engine.u
Fire.u
FPSGame.u
FX2.u
FX.u
GameTypes.int
GameTypes.u
icon.png
Inventory.u
IpDrv.u
JoyButtons.ini
libopenal.so.1
libSDL2-2.0.so.0
libSDL2-2.0.so.1
libsteam_api.so
libsteam.so
libtier0_s.so
libvstdlib_s.so
MoreGame.u
MultiAnnouncerInfo.int
MultiBase.int
MultiBase.u
MultiGame.int
MultiGame.u
MultiplayerInfo.int
MultiStuff.int
MultiStuff.u
openal.so
P2R.u
People.u
postal2-bin
Postal2Extras.u
Postal2Game.u
Postal2Holidays.u
Postal2.int
Postal2Splash.bmp
PostalArcade.u
ReopeningJune2016Scr.u
SetupSuburbs.int
Shell.u
steam_appid.txt
steamclient.so
steam_settings
Subtitles.ini
testmap.int
UBrowser.u
UDebugger.int
UDebugMenu.u
UnrealEd.int
UnrealEd.u
UTBrowser.u
UTServerAdmin.u
UWeb.u
UWindow.u
Version.ini
Window.int
WorkshopInfo.int
```

结论：`System/` 中没有 `ucc`、`make` 或 `PostED` 可执行文件；只有游戏本体 `postal2-bin` 和共享库、`.u`/`.int` 数据文件及配置。

#### 命令 3：`find game -iname '*.ini' | head -20`

```text
game/POSTAL 2/Paradise Lost/System/DefUser.ini
game/POSTAL 2/Paradise Lost/System/Default.ini
game/POSTAL 2/Paradise Lost/System/JoyButtons.ini
game/POSTAL 2/Paradise Lost/System/Subtitles.ini
game/POSTAL 2/Paradise Lost/System/Version.ini
game/POSTAL 2/System/DefUser.ini
game/POSTAL 2/System/Default.ini
game/POSTAL 2/System/JoyButtons.ini
game/POSTAL 2/System/Subtitles.ini
game/POSTAL 2/System/Version.ini
```

#### 配置内 `EditPackages` 行（`grep -rn 'EditPackages' game --include='*.ini'` 原文）

```text
game/POSTAL 2/Paradise Lost/System/Default.ini:279:EditPackages=Core
game/POSTAL 2/Paradise Lost/System/Default.ini:280:EditPackages=Engine
game/POSTAL 2/Paradise Lost/System/Default.ini:281:EditPackages=Fire
game/POSTAL 2/Paradise Lost/System/Default.ini:282:EditPackages=Editor
game/POSTAL 2/Paradise Lost/System/Default.ini:283:EditPackages=UWindow
game/POSTAL 2/Paradise Lost/System/Default.ini:284:EditPackages=UnrealEd
game/POSTAL 2/Paradise Lost/System/Default.ini:285:EditPackages=IpDrv
game/POSTAL 2/Paradise Lost/System/Default.ini:286:EditPackages=UWeb
game/POSTAL 2/Paradise Lost/System/Default.ini:287:EditPackages=FPSGame
game/POSTAL 2/Paradise Lost/System/Default.ini:288:EditPackages=BaseFX
game/POSTAL 2/Paradise Lost/System/Default.ini:289:EditPackages=Postal2Game
game/POSTAL 2/Paradise Lost/System/Default.ini:290:EditPackages=MultiBase
game/POSTAL 2/Paradise Lost/System/Default.ini:291:EditPackages=MoreGame
game/POSTAL 2/Paradise Lost/System/Default.ini:292:EditPackages=FX
game/POSTAL 2/Paradise Lost/System/Default.ini:293:EditPackages=FX2
game/POSTAL 2/Paradise Lost/System/Default.ini:294:EditPackages=AWPStuffToo
game/POSTAL 2/Paradise Lost/System/Default.ini:295:EditPackages=AWEffects
game/POSTAL 2/Paradise Lost/System/Default.ini:296:EditPackages=Inventory
game/POSTAL 2/Paradise Lost/System/Default.ini:297:EditPackages=AIPack
game/POSTAL 2/Paradise Lost/System/Default.ini:298:EditPackages=BasePeople
game/POSTAL 2/Paradise Lost/System/Default.ini:299:EditPackages=People
game/POSTAL 2/Paradise Lost/System/Default.ini:300:EditPackages=AWInventory
game/POSTAL 2/Paradise Lost/System/Default.ini:301:EditPackages=AWPStuff
game/POSTAL 2/Paradise Lost/System/Default.ini:302:EditPackages=Postal2Extras
game/POSTAL 2/Paradise Lost/System/Default.ini:303:EditPackages=GameTypes
game/POSTAL 2/Paradise Lost/System/Default.ini:304:EditPackages=AWGame
game/POSTAL 2/Paradise Lost/System/Default.ini:305:EditPackages=AWPawns
game/POSTAL 2/Paradise Lost/System/Default.ini:306:EditPackages=AWWrapGame
game/POSTAL 2/Paradise Lost/System/Default.ini:307:EditPackages=MultiStuff
game/POSTAL 2/Paradise Lost/System/Default.ini:308:EditPackages=MultiGame
game/POSTAL 2/Paradise Lost/System/Default.ini:309:EditPackages=UTServerAdmin
game/POSTAL 2/Paradise Lost/System/Default.ini:310:EditPackages=UBrowser
game/POSTAL 2/Paradise Lost/System/Default.ini:311:EditPackages=UTBrowser
game/POSTAL 2/Paradise Lost/System/Default.ini:312:EditPackages=UDebugMenu
game/POSTAL 2/Paradise Lost/System/Default.ini:313:EditPackages=Shell
game/POSTAL 2/Paradise Lost/System/Default.ini:314:EditPackages=AWShell
game/POSTAL 2/Paradise Lost/System/Default.ini:315:EditPackages=Postal2Holidays
game/POSTAL 2/Paradise Lost/System/Default.ini:316:EditPackages=EDStuff
game/POSTAL 2/Paradise Lost/System/Default.ini:317:EditPackages=P2R
game/POSTAL 2/Paradise Lost/System/Default.ini:318:EditPackages=PostalArcade
game/POSTAL 2/Paradise Lost/System/Default.ini:319:EditPackages=PLBase
game/POSTAL 2/Paradise Lost/System/Default.ini:320:EditPackages=PLFX
game/POSTAL 2/Paradise Lost/System/Default.ini:321:EditPackages=PLInventory
game/POSTAL 2/Paradise Lost/System/Default.ini:322:EditPackages=PLPawns
game/POSTAL 2/Paradise Lost/System/Default.ini:323:EditPackages=PLGame
game/POSTAL 2/Paradise Lost/System/Default.ini:324:EditPackages=PLShell
game/POSTAL 2/Paradise Lost/System/Default.ini:325:EditPackages=RevSkr01
game/POSTAL 2/Paradise Lost/System/Default.ini:326:EditPackages=RevSkr02
game/POSTAL 2/Paradise Lost/System/Default.ini:452:EditPackages=Core
game/POSTAL 2/Paradise Lost/System/Default.ini:453:EditPackages=Engine
game/POSTAL 2/Paradise Lost/System/Default.ini:454:EditPackages=Fire
game/POSTAL 2/Paradise Lost/System/Default.ini:455:EditPackages=Editor
game/POSTAL 2/Paradise Lost/System/Default.ini:456:EditPackages=UWindow
game/POSTAL 2/Paradise Lost/System/Default.ini:457:EditPackages=UnrealEd
game/POSTAL 2/Paradise Lost/System/Default.ini:458:EditPackages=IpDrv
game/POSTAL 2/Paradise Lost/System/Default.ini:459:EditPackages=UWeb
game/POSTAL 2/Paradise Lost/System/Default.ini:460:EditPackages=FPSGame
game/POSTAL 2/Paradise Lost/System/Default.ini:461:EditPackages=BaseFX
game/POSTAL 2/Paradise Lost/System/Default.ini:462:EditPackages=Postal2Game
game/POSTAL 2/Paradise Lost/System/Default.ini:463:EditPackages=MultiBase
game/POSTAL 2/Paradise Lost/System/Default.ini:464:EditPackages=MoreGame
game/POSTAL 2/Paradise Lost/System/Default.ini:465:EditPackages=FX
game/POSTAL 2/Paradise Lost/System/Default.ini:466:EditPackages=FX2
game/POSTAL 2/Paradise Lost/System/Default.ini:467:EditPackages=AWPStuffToo
game/POSTAL 2/Paradise Lost/System/Default.ini:468:EditPackages=AWEffects
game/POSTAL 2/Paradise Lost/System/Default.ini:469:EditPackages=Inventory
game/POSTAL 2/Paradise Lost/System/Default.ini:470:EditPackages=AIPack
game/POSTAL 2/Paradise Lost/System/Default.ini:471:EditPackages=BasePeople
game/POSTAL 2/Paradise Lost/System/Default.ini:472:EditPackages=People
game/POSTAL 2/Paradise Lost/System/Default.ini:473:EditPackages=AWInventory
game/POSTAL 2/Paradise Lost/System/Default.ini:474:EditPackages=AWPStuff
game/POSTAL 2/Paradise Lost/System/Default.ini:475:EditPackages=GameTypes
game/POSTAL 2/Paradise Lost/System/Default.ini:476:EditPackages=AWGame
game/POSTAL 2/Paradise Lost/System/Default.ini:477:EditPackages=AWPawns
game/POSTAL 2/Paradise Lost/System/Default.ini:478:EditPackages=AWWrapGame
game/POSTAL 2/Paradise Lost/System/Default.ini:479:EditPackages=MultiStuff
game/POSTAL 2/Paradise Lost/System/Default.ini:480:EditPackages=MultiGame
game/POSTAL 2/Paradise Lost/System/Default.ini:481:EditPackages=UTServerAdmin
game/POSTAL 2/Paradise Lost/System/Default.ini:482:EditPackages=UBrowser
game/POSTAL 2/Paradise Lost/System/Default.ini:483:EditPackages=UTBrowser
game/POSTAL 2/Paradise Lost/System/Default.ini:484:EditPackages=UDebugMenu
game/POSTAL 2/Paradise Lost/System/Default.ini:485:EditPackages=Shell
game/POSTAL 2/Paradise Lost/System/Default.ini:486:EditPackages=AWShell
game/POSTAL 2/Paradise Lost/System/Default.ini:487:EditPackages=Postal2Extras
game/POSTAL 2/Paradise Lost/System/Default.ini:488:EditPackages=Postal2Holidays
game/POSTAL 2/Paradise Lost/System/Default.ini:489:EditPackages=EDStuff
game/POSTAL 2/Paradise Lost/System/Default.ini:490:EditPackages=P2R
game/POSTAL 2/Paradise Lost/System/Default.ini:491:EditPackages=PostalArcade
game/POSTAL 2/Paradise Lost/System/Default.ini:492:EditPackages=PLBase
game/POSTAL 2/Paradise Lost/System/Default.ini:493:EditPackages=PLFX
game/POSTAL 2/Paradise Lost/System/Default.ini:494:EditPackages=PLInventory
game/POSTAL 2/Paradise Lost/System/Default.ini:495:EditPackages=PLPawns
game/POSTAL 2/Paradise Lost/System/Default.ini:496:EditPackages=PLGame
game/POSTAL 2/Paradise Lost/System/Default.ini:497:EditPackages=PLShell
game/POSTAL 2/Paradise Lost/System/Default.ini:498:EditPackages=RevSkr01
game/POSTAL 2/Paradise Lost/System/Default.ini:499:EditPackages=RevSkr02
game/POSTAL 2/System/Default.ini:308:EditPackages=Core
game/POSTAL 2/System/Default.ini:309:EditPackages=Engine
game/POSTAL 2/System/Default.ini:310:EditPackages=Fire
game/POSTAL 2/System/Default.ini:311:EditPackages=Editor
game/POSTAL 2/System/Default.ini:312:EditPackages=UWindow
game/POSTAL 2/System/Default.ini:313:EditPackages=UnrealEd
game/POSTAL 2/System/Default.ini:314:EditPackages=IpDrv
game/POSTAL 2/System/Default.ini:315:EditPackages=UWeb
game/POSTAL 2/System/Default.ini:316:EditPackages=FPSGame
game/POSTAL 2/System/Default.ini:317:EditPackages=BaseFX
game/POSTAL 2/System/Default.ini:318:EditPackages=Postal2Game
game/POSTAL 2/System/Default.ini:319:EditPackages=MultiBase
game/POSTAL 2/System/Default.ini:320:EditPackages=MoreGame
game/POSTAL 2/System/Default.ini:321:EditPackages=FX
game/POSTAL 2/System/Default.ini:322:EditPackages=FX2
game/POSTAL 2/System/Default.ini:323:EditPackages=AWPStuffToo
game/POSTAL 2/System/Default.ini:324:EditPackages=AWEffects
game/POSTAL 2/System/Default.ini:325:EditPackages=Inventory
game/POSTAL 2/System/Default.ini:326:EditPackages=AIPack
game/POSTAL 2/System/Default.ini:327:EditPackages=BasePeople
game/POSTAL 2/System/Default.ini:328:EditPackages=People
game/POSTAL 2/System/Default.ini:329:EditPackages=AWInventory
game/POSTAL 2/System/Default.ini:330:EditPackages=AWPStuff
game/POSTAL 2/System/Default.ini:331:EditPackages=Postal2Extras
game/POSTAL 2/System/Default.ini:332:EditPackages=GameTypes
game/POSTAL 2/System/Default.ini:333:EditPackages=AWGame
game/POSTAL 2/System/Default.ini:334:EditPackages=AWPawns
game/POSTAL 2/System/Default.ini:335:EditPackages=AWWrapGame
game/POSTAL 2/System/Default.ini:336:EditPackages=MultiStuff
game/POSTAL 2/System/Default.ini:337:EditPackages=MultiGame
game/POSTAL 2/System/Default.ini:338:EditPackages=UTServerAdmin
game/POSTAL 2/System/Default.ini:339:EditPackages=UBrowser
game/POSTAL 2/System/Default.ini:340:EditPackages=UTBrowser
game/POSTAL 2/System/Default.ini:341:EditPackages=UDebugMenu
game/POSTAL 2/System/Default.ini:342:EditPackages=Shell
game/POSTAL 2/System/Default.ini:343:EditPackages=AWShell
game/POSTAL 2/System/Default.ini:344:EditPackages=Postal2Holidays
game/POSTAL 2/System/Default.ini:345:EditPackages=EDStuff
game/POSTAL 2/System/Default.ini:346:EditPackages=P2R
game/POSTAL 2/System/Default.ini:347:EditPackages=PostalArcade
game/POSTAL 2/System/Default.ini:610:EditPackages=Core
game/POSTAL 2/System/Default.ini:611:EditPackages=Engine
game/POSTAL 2/System/Default.ini:612:EditPackages=Fire
game/POSTAL 2/System/Default.ini:613:EditPackages=Editor
game/POSTAL 2/System/Default.ini:614:EditPackages=UWindow
game/POSTAL 2/System/Default.ini:615:EditPackages=UnrealEd
game/POSTAL 2/System/Default.ini:616:EditPackages=IpDrv
game/POSTAL 2/System/Default.ini:617:EditPackages=UWeb
game/POSTAL 2/System/Default.ini:618:EditPackages=FPSGame
game/POSTAL 2/System/Default.ini:619:EditPackages=BaseFX
game/POSTAL 2/System/Default.ini:620:EditPackages=Postal2Game
game/POSTAL 2/System/Default.ini:621:EditPackages=MultiBase
game/POSTAL 2/System/Default.ini:622:EditPackages=MoreGame
game/POSTAL 2/System/Default.ini:623:EditPackages=FX
game/POSTAL 2/System/Default.ini:624:EditPackages=FX2
game/POSTAL 2/System/Default.ini:625:EditPackages=AWPStuffToo
game/POSTAL 2/System/Default.ini:626:EditPackages=AWEffects
game/POSTAL 2/System/Default.ini:627:EditPackages=Inventory
game/POSTAL 2/System/Default.ini:628:EditPackages=AIPack
game/POSTAL 2/System/Default.ini:629:EditPackages=BasePeople
game/POSTAL 2/System/Default.ini:630:EditPackages=People
game/POSTAL 2/System/Default.ini:631:EditPackages=AWInventory
game/POSTAL 2/System/Default.ini:632:EditPackages=AWPStuff
game/POSTAL 2/System/Default.ini:633:EditPackages=GameTypes
game/POSTAL 2/System/Default.ini:634:EditPackages=AWGame
game/POSTAL 2/System/Default.ini:635:EditPackages=AWPawns
game/POSTAL 2/System/Default.ini:636:EditPackages=AWWrapGame
game/POSTAL 2/System/Default.ini:637:EditPackages=MultiStuff
game/POSTAL 2/System/Default.ini:638:EditPackages=MultiGame
game/POSTAL 2/System/Default.ini:639:EditPackages=UTServerAdmin
game/POSTAL 2/System/Default.ini:640:EditPackages=UBrowser
game/POSTAL 2/System/Default.ini:641:EditPackages=UTBrowser
game/POSTAL 2/System/Default.ini:642:EditPackages=UDebugMenu
game/POSTAL 2/System/Default.ini:643:EditPackages=Shell
game/POSTAL 2/System/Default.ini:644:EditPackages=AWShell
game/POSTAL 2/System/Default.ini:645:EditPackages=Postal2Extras
game/POSTAL 2/System/Default.ini:646:EditPackages=Postal2Holidays
game/POSTAL 2/System/Default.ini:647:EditPackages=EDStuff
game/POSTAL 2/System/Default.ini:648:EditPackages=P2R
game/POSTAL 2/System/Default.ini:649:EditPackages=PostalArcade
```

说明：这些只是 `Default.ini` 中供 `UE2` 编辑器/构建工具读取的 `EditPackages` 配置项；配置文件本身不是编译器。`grep -rn 'EditPackages' game --include='*.int'` 无输出（退出码 1）。

### 1.2 对疑似项的补充核实

```text
$ stat -c '%n | %s bytes | %A' \
    'game/POSTAL 2/System/UnrealEd.u' \
    'game/POSTAL 2/System/UnrealEd.int' \
    'game/POSTAL 2/Paradise Lost/System/UnrealEd.int' \
    'game/POSTAL 2/Textures/PostEd.utx' \
    'game/POSTAL 2/StaticMeshes/PostEdMeshes.usx'
game/POSTAL 2/System/UnrealEd.u | 8407 bytes | -rw-------
game/POSTAL 2/System/UnrealEd.int | 1692 bytes | -rw-------
game/POSTAL 2/Paradise Lost/System/UnrealEd.int | 1684 bytes | -rw-------
game/POSTAL 2/Textures/PostEd.utx | 8608769 bytes | -rw-------
game/POSTAL 2/StaticMeshes/PostEdMeshes.usx | 1186969 bytes | -rw-------

$ file 'game/POSTAL 2/System/UnrealEd.u' 'game/POSTAL 2/System/UnrealEd.int' 'game/POSTAL 2/System/postal2-bin'
game/POSTAL 2/System/UnrealEd.u:   Unreal Engine package (little-endian), version 118/002, names: 90, imports: 23, exports: 68
game/POSTAL 2/System/UnrealEd.int: Generic INItialization configuration [AssetSearch]
game/POSTAL 2/System/postal2-bin:  ELF 32-bit LSB executable, Intel 80386, version 1 (GNU/Linux), dynamically linked, interpreter /lib/ld-linux.so.2, for GNU/Linux 2.6.24, BuildID[sha1]=ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870, with debug_info, not stripped

$ find game \( -iname 'make*' -o -iname 'ucc*' -o -iname '*compiler*' -o -iname '*build*' \) | head -50
（无输出）

$ find 'game/POSTAL 2/System' -maxdepth 1 -type f -perm /111 ! -name '*.so*' -printf '%f\n' | sort
postal2-bin
```

结论：`UnrealEd.u` 是 8,407 字节的 UE2 数据包桩（package version 118/002），不是可执行程序；`UnrealEd.int` 是配置；`PostEd.utx` / `PostEdMeshes.usx` 是资源包；`System/` 下除共享库外唯一可执行文件是游戏本体 `postal2-bin`。全仓（排除 `.git`）按 `ucc*` / `PostED*` / `UnrealEd*` 搜索只命中上述 game 数据文件及 UnrealScript 源码（`decompiled_functions/.../PostEditChange.uc`、`ref/.../UnrealEd/Classes/UnrealEdEngine.uc`），无编译器可执行文件。

### 1.3 编译器盘点结论

- **编译器：无。**
- 已查找路径：`game/` 全树（包含 `game/POSTAL 2/System/`、`game/POSTAL 2/Paradise Lost/System/`、`game/POSTAL 2/Textures/`、`game/POSTAL 2/StaticMeshes/`）及工程根排除 `.git` 的全仓。
- 已查模式：`ucc*`、`PostED*`、`UnrealEd*`、`make*`、`*compiler*`、`*build*`；并检查 `game/` 下所有 `*.ini` 配置中的 `EditPackages` 行。
- 未发现疑似编译器可执行文件，因此没有执行任何 `--help` / 无参探测；没有运行编译；没有下载或安装任何工具。
- 遵循任务书「若确认无编译器：停」：步骤 2、步骤 3 均未执行，等待用户拍板。

---

## 2. 底座对账（步骤 2）

**未做。** 原因：步骤 2 前置条件为「有编译器才做」，本机 `game/` 中无 `ucc`/`make`/可执行 `PostED`；按步骤 1 要求停下。三处类文件差集名单与 `__NFUN_`/`goto` 统计均未在本报告中给出。

---

## 3. 编译试验（步骤 3）

**未编译。** 原因：未找到编译器；未创建 `rebuild/Postal2Game/Classes/` 拷贝，未改动 `game/`，未尝试任何构建命令。因此无编译命令、无退出码、无报错总数与分类计数。

---

## 4. 三个候选方案及各自缺口（仅建议，不执行）

1. **Windows `ucc` + Wine**
   - 缺：与 POSTAL 2 v5100 / UE2 包版本（本机 `UnrealEd.u` 显示 `version 118/002`）匹配的 Windows Unreal Engine 2 编译器工具链（`ucc.exe`/`make` 及配套引擎文件/配置）；当前本地安装内只有 Linux 游戏二进制和 `.u`/`.int` 数据文件，没有可用的 `ucc`。
   - 另需：经批准后确认 Wine 运行环境是否存在并测试该 Windows 工具链；本试点未下载、未安装、未探测 Wine。
2. **PostED**
   - 缺：PostED 编辑器本体/可执行文件；当前本地只有 `PostEd.utx`（8,608,769 字节贴图包）和 `PostEdMeshes.usx`（1,186,969 字节静态网格包），均不是编辑器程序。
   - 另需：确认所获 PostED 版本能否加载/编译版本 118 的 UE2 包及是否支持命令行批量编译；本试点未下载、未安装。
3. **只做源码清理、不编译**
   - 缺：不依赖缺失的编译器，但需要批准将 kizoky 的 136 个 `.uc` 拷贝到隔离目录（如 `rebuild/Postal2Game/Classes/`）并开展静态清理/差异审计（`__NFUN_*`、`goto`、版本差异等）。
   - 限制：只能产出源码整理与差异清单，无法满足「用现有工具链重新编译 Postal2Game」这一试点验证目标；不能声称可编译。是否开展需用户明确批准；本试点未执行第 2、3 步。

---

## 5. 产物与边界

- 本报告位于 `rebuild/PILOT_REPORT.md`，仅提交到 `rebuild/postal2game-pilot` 分支。
- 未修改 `game/` 下任何文件；未触碰 sealed 证据包、既有验收包、manifest 或全局未决登记。
- 未开始逐个修复 136 个类；未下载/安装任何工具。
