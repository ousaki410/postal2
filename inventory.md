# POSTAL 2 (Linux) 资源盘点 — inventory

> 只读盘点：未解压、未安装、未修改任何游戏文件。数据来自对 `postal_2_v5100.run` 内嵌 RAR5 归档头部（file header）的直接解析，大小均为**解包后**的真实字节数。

## 0. 结论速览

| 项 | 结果 |
|---|---|
| 项目目录内文件数 | 1（无子目录） |
| 游戏本体是否已安装 | **否**。目录内只有一个自解压安装包，没有实体 `System/`、`Maps/` 等目录 |
| 安装包 | `postal_2_v5100.run` — YAD Simple Installer (sh + 内嵌 RAR5) |
| 安装包大小 | 2,703,800,250 字节 (2.70 GB) |
| 包内内容 | `POSTAL 2/` 主游戏 + `POSTAL 2/Paradise Lost/` DLC，共 **1151 个文件 / 27 个目录 / 6.75 GB** |
| 版本标记 | 安装包内部版本串为 `5100`（v5100，即 Steam 版 POSTAL 2 + Paradise Lost）；**未见 v1407 标识** |
| `.u` 包 | 50 个，26.6 MB |
| `.utx` 包 | 184 个，2109.1 MB |
| `.ukx` 包 | 53 个，205.9 MB |
| v1407 官方源码 | **不在**（无 `.uc`、无 `Src/`、无 `.sln`/`.vcxproj`） |

## 1. 目录结构

### 1.1 项目目录（磁盘实况）

```
/agent_data/Projects/postal_rebuilt/
└── postal_2_v5100.run      2.70 GB   (2,703,800,250 B)
```

- 总计 2.6 GiB，1 个文件，0 个子目录。
- 安装包结构：`#!/usr/bin/env sh` 脚本头（750 行，含 YAD GUI 逻辑）+ 偏移 `888,661` 处的 RAR5 归档（magic `Rar!\x1a\x07\x01\x00`）。
- 安装包声明的解包后大小 `appsz=6753456325`（6.75 GB），与解析结果一致。
- 安装包来源字段：`repurl=https://rutracker.org/forum/viewtopic.php?t=6461869`（即该 `.run` 为第三方重打包的 Steam 版，非官方 Linux 安装器）。

### 1.2 解包后应有的目录树（包内）

```
POSTAL 2/
├── Animations/
├── Cache/
├── EmptySteamDepot/
├── KarmaData/
├── Maps/
├── Movies/
├── Music/
├── Paradise Lost/
├── Sounds/
├── StaticMeshes/
├── System/
├── Textures/
└── Paradise Lost/          (DLC，独立一份完整目录树：Maps/Textures/Sounds/System/...)
```

各部分体积（解包后）：

| 路径 | 文件数 | 大小 |
|---|---:|---:|
| **POSTAL 2/Paradise Lost/** 合计 | 551 | 3.10 GB |
| ├─ Textures | 64 | 1044.7 MB |
| ├─ StaticMeshes | 38 | 587.7 MB |
| ├─ Sounds | 25 | 584.8 MB |
| ├─ Maps | 46 | 422.7 MB |
| ├─ Movies | 11 | 214.9 MB |
| ├─ Music | 39 | 82.3 MB |
| ├─ System | 305 | 80.6 MB |
| ├─ Animations | 21 | 77.4 MB |
| ├─ KarmaData | 1 | 0.3 MB |
| ├─ Cache | 1 | 0.0 MB |
| **POSTAL 2/** 合计 | 1151 | 6.75 GB |
| ├─ Paradise Lost | 551 | 3095.4 MB |
| ├─ Sounds | 53 | 1082.2 MB |
| ├─ Textures | 120 | 1064.4 MB |
| ├─ Maps | 109 | 710.0 MB |
| ├─ StaticMeshes | 72 | 421.1 MB |
| ├─ Movies | 7 | 132.2 MB |
| ├─ Animations | 32 | 128.5 MB |
| ├─ System | 169 | 104.0 MB |
| ├─ Music | 20 | 15.0 MB |
| ├─ KarmaData | 15 | 0.5 MB |
| ├─ (root) | 2 | 0.2 MB |
| ├─ Cache | 1 | 0.0 MB |

说明：`Paradise Lost/` 是 DLC，自带完整的 Maps/Textures/Sounds/System 等目录，与主游戏同名资源并存（如 `Postal2Game.u` 与 `PLGame.u`）。

### 1.3 System 目录

| System 目录 | 文件数 | 大小 |
|---|---:|---:|
| `POSTAL 2/System` | 169 | 104.0 MB |
| `POSTAL 2/Paradise Lost/System` | 305 | 80.6 MB |

**主游戏 `POSTAL 2/System/`（顶层，不含 steam_settings 内的 92 张成就 jpg）**：

| 文件 | 字节 | 大小 |
|---|---:|---:|
| `AIPack.u` | 1,456,263 | 1.46 MB |
| `AWEffects.u` | 75,962 | 0.08 MB |
| `AWGame.u` | 574 | 0.00 MB |
| `AWInventory.u` | 287,635 | 0.29 MB |
| `AWPStuff.u` | 280,298 | 0.28 MB |
| `AWPStuffToo.u` | 31,197 | 0.03 MB |
| `AWPawns.u` | 704,040 | 0.70 MB |
| `AWShell.u` | 35,064 | 0.04 MB |
| `AWWrapGame.u` | 580 | 0.00 MB |
| `BaseFX.u` | 142,462 | 0.14 MB |
| `BasePeople.u` | 1,811,570 | 1.81 MB |
| `Core.int` | 3,837 | 0.00 MB |
| `Core.u` | 69,714 | 0.07 MB |
| `DefUser.ini` | 5,806 | 0.01 MB |
| `Default.ini` | 14,622 | 0.01 MB |
| `EDStuff.u` | 252,383 | 0.25 MB |
| `Editor.int` | 5,253 | 0.01 MB |
| `Editor.u` | 587,355 | 0.59 MB |
| `Engine.int` | 14,023 | 0.01 MB |
| `Engine.u` | 5,101,132 | 5.10 MB |
| `FPSGame.u` | 529,759 | 0.53 MB |
| `FX.u` | 681,843 | 0.68 MB |
| `FX2.u` | 40,241 | 0.04 MB |
| `Fire.u` | 15,763 | 0.02 MB |
| `GameTypes.int` | 13,375 | 0.01 MB |
| `GameTypes.u` | 690,562 | 0.69 MB |
| `Inventory.u` | 1,122,893 | 1.12 MB |
| `IpDrv.u` | 55,069 | 0.06 MB |
| `JoyButtons.ini` | 27,087 | 0.03 MB |
| `MoreGame.u` | 406,805 | 0.41 MB |
| `MultiAnnouncerInfo.int` | 114 | 0.00 MB |
| `MultiBase.int` | 1,768 | 0.00 MB |
| `MultiBase.u` | 563,552 | 0.56 MB |
| `MultiGame.int` | 11,990 | 0.01 MB |
| `MultiGame.u` | 251,908 | 0.25 MB |
| `MultiStuff.int` | 1,523 | 0.00 MB |
| `MultiStuff.u` | 85,069 | 0.09 MB |
| `MultiplayerInfo.int` | 4,177 | 0.00 MB |
| `P2R.u` | 34,328 | 0.03 MB |
| `People.u` | 284,760 | 0.28 MB |
| `Postal2.int` | 103 | 0.00 MB |
| `Postal2Extras.u` | 270,287 | 0.27 MB |
| `Postal2Game.u` | 3,912,023 | 3.91 MB |
| `Postal2Holidays.u` | 427,648 | 0.43 MB |
| `Postal2Splash.bmp` | 197,688 | 0.20 MB |
| `PostalArcade.u` | 152,806 | 0.15 MB |
| `ReopeningJune2016Scr.u` | 6,895 | 0.01 MB |
| `SetupSuburbs.int` | 318 | 0.00 MB |
| `Shell.u` | 1,459,278 | 1.46 MB |
| `Subtitles.ini` | 4,101,106 | 4.10 MB |
| `UBrowser.u` | 365,305 | 0.37 MB |
| `UDebugMenu.u` | 228,134 | 0.23 MB |
| `UDebugger.int` | 209 | 0.00 MB |
| `UTBrowser.u` | 224,417 | 0.22 MB |
| `UTServerAdmin.u` | 122,193 | 0.12 MB |
| `UWeb.u` | 32,042 | 0.03 MB |
| `UWindow.u` | 727,252 | 0.73 MB |
| `UnrealEd.int` | 1,692 | 0.00 MB |
| `UnrealEd.u` | 8,407 | 0.01 MB |
| `Version.ini` | 125 | 0.00 MB |
| `Window.int` | 2,925 | 0.00 MB |
| `WorkshopInfo.int` | 279 | 0.00 MB |
| `icon.png` | 109,750 | 0.11 MB |
| `libSDL2-2.0.so.0` | 4,584,402 | 4.58 MB |
| `libSDL2-2.0.so.1` | 4,584,402 | 4.58 MB |
| `libopenal.so.1` | 297,452 | 0.30 MB |
| `libsteam.so` | 4,217,996 | 4.22 MB |
| `libsteam_api.so` | 3,673,036 | 3.67 MB |
| `libtier0_s.so` | 187,151 | 0.19 MB |
| `libvstdlib_s.so` | 231,443 | 0.23 MB |
| `openal.so` | 333,933 | 0.33 MB |
| `postal2-bin` | 54,057,265 | 54.06 MB |
| `steam_appid.txt` | 9 | 0.00 MB |
| `steamclient.so` | 3,443,468 | 3.44 MB |
| `testmap.int` | 287 | 0.00 MB |

要点：
- 可执行文件是 **Linux 原生 ELF**：`postal2-bin` (54.06 MB) 与 `paradiselost-bin`，由 `run.sh` 拉起。
- 依赖库随包：`libSDL2-2.0.so.0/.1`、`libopenal.so.1`、`openal.so`、`libsteam.so`、`libsteam_api.so`、`libtier0_s.so`、`libvstdlib_s.so`、`steamclient.so`。
- `steam_settings/` 为 Steam 模拟层配置（含 `achievements.json` 与 92 张成就图标 jpg）。
- 包内**没有** `ucc` / `unreal` 命令行工具，只有 `UnrealEd.u`（8 KB 存根，非可执行编辑器）。

## 2. 包清单

### 2.1 `.u` 包 — 50 个，合计 26.6 MB

| 文件 | 字节 | 大小 |
|---|---:|---:|
| `POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u` | 328,643 | 0.33 MB |
| `POSTAL 2/Paradise Lost/System/PLBase.u` | 44,158 | 0.04 MB |
| `POSTAL 2/Paradise Lost/System/PLFX.u` | 177,214 | 0.18 MB |
| `POSTAL 2/Paradise Lost/System/PLGame.u` | 452,851 | 0.45 MB |
| `POSTAL 2/Paradise Lost/System/PLInventory.u` | 301,864 | 0.30 MB |
| `POSTAL 2/Paradise Lost/System/PLPawns.u` | 1,580,871 | 1.58 MB |
| `POSTAL 2/Paradise Lost/System/PLShell.u` | 175,926 | 0.18 MB |
| `POSTAL 2/Paradise Lost/System/RevSkr01.u` | 23,673 | 0.02 MB |
| `POSTAL 2/Paradise Lost/System/RevSkr02.u` | 17,528 | 0.02 MB |
| `POSTAL 2/System/AIPack.u` | 1,456,263 | 1.46 MB |
| `POSTAL 2/System/AWEffects.u` | 75,962 | 0.08 MB |
| `POSTAL 2/System/AWGame.u` | 574 | 0.00 MB |
| `POSTAL 2/System/AWInventory.u` | 287,635 | 0.29 MB |
| `POSTAL 2/System/AWPStuff.u` | 280,298 | 0.28 MB |
| `POSTAL 2/System/AWPStuffToo.u` | 31,197 | 0.03 MB |
| `POSTAL 2/System/AWPawns.u` | 704,040 | 0.70 MB |
| `POSTAL 2/System/AWShell.u` | 35,064 | 0.04 MB |
| `POSTAL 2/System/AWWrapGame.u` | 580 | 0.00 MB |
| `POSTAL 2/System/BaseFX.u` | 142,462 | 0.14 MB |
| `POSTAL 2/System/BasePeople.u` | 1,811,570 | 1.81 MB |
| `POSTAL 2/System/Core.u` | 69,714 | 0.07 MB |
| `POSTAL 2/System/EDStuff.u` | 252,383 | 0.25 MB |
| `POSTAL 2/System/Editor.u` | 587,355 | 0.59 MB |
| `POSTAL 2/System/Engine.u` | 5,101,132 | 5.10 MB |
| `POSTAL 2/System/FPSGame.u` | 529,759 | 0.53 MB |
| `POSTAL 2/System/FX.u` | 681,843 | 0.68 MB |
| `POSTAL 2/System/FX2.u` | 40,241 | 0.04 MB |
| `POSTAL 2/System/Fire.u` | 15,763 | 0.02 MB |
| `POSTAL 2/System/GameTypes.u` | 690,562 | 0.69 MB |
| `POSTAL 2/System/Inventory.u` | 1,122,893 | 1.12 MB |
| `POSTAL 2/System/IpDrv.u` | 55,069 | 0.06 MB |
| `POSTAL 2/System/MoreGame.u` | 406,805 | 0.41 MB |
| `POSTAL 2/System/MultiBase.u` | 563,552 | 0.56 MB |
| `POSTAL 2/System/MultiGame.u` | 251,908 | 0.25 MB |
| `POSTAL 2/System/MultiStuff.u` | 85,069 | 0.09 MB |
| `POSTAL 2/System/P2R.u` | 34,328 | 0.03 MB |
| `POSTAL 2/System/People.u` | 284,760 | 0.28 MB |
| `POSTAL 2/System/Postal2Extras.u` | 270,287 | 0.27 MB |
| `POSTAL 2/System/Postal2Game.u` | 3,912,023 | 3.91 MB |
| `POSTAL 2/System/Postal2Holidays.u` | 427,648 | 0.43 MB |
| `POSTAL 2/System/PostalArcade.u` | 152,806 | 0.15 MB |
| `POSTAL 2/System/ReopeningJune2016Scr.u` | 6,895 | 0.01 MB |
| `POSTAL 2/System/Shell.u` | 1,459,278 | 1.46 MB |
| `POSTAL 2/System/UBrowser.u` | 365,305 | 0.37 MB |
| `POSTAL 2/System/UDebugMenu.u` | 228,134 | 0.23 MB |
| `POSTAL 2/System/UTBrowser.u` | 224,417 | 0.22 MB |
| `POSTAL 2/System/UTServerAdmin.u` | 122,193 | 0.12 MB |
| `POSTAL 2/System/UWeb.u` | 32,042 | 0.03 MB |
| `POSTAL 2/System/UWindow.u` | 727,252 | 0.73 MB |
| `POSTAL 2/System/UnrealEd.u` | 8,407 | 0.01 MB |

> 注：`POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u` 是解包重名冲突的产物——归档里有两份不同内容的 `PLGame.u`（328,643 B 与 452,851 B），重打包工具给其中一份加了前缀；实际加载的是 `PLGame.u`。

### 2.2 `.utx` 包 — 184 个，合计 2109.1 MB

| 文件 | 字节 | 大小 |
|---|---:|---:|
| `POSTAL 2/Paradise Lost/Textures/BossRushTex.utx` | 1,705,044 | 1.71 MB |
| `POSTAL 2/Paradise Lost/Textures/Desert.utx` | 25,652,723 | 25.65 MB |
| `POSTAL 2/Paradise Lost/Textures/FallbackMaterialsPL.utx` | 17,143 | 0.02 MB |
| `POSTAL 2/Paradise Lost/Textures/GCCTEX.utx` | 3,018,817 | 3.02 MB |
| `POSTAL 2/Paradise Lost/Textures/Growroom.utx` | 7,613,192 | 7.61 MB |
| `POSTAL 2/Paradise Lost/Textures/HellTex.utx` | 11,013,244 | 11.01 MB |
| `POSTAL 2/Paradise Lost/Textures/KatanaTex.utx` | 5,593,815 | 5.59 MB |
| `POSTAL 2/Paradise Lost/Textures/LavaLamp_TEX.utx` | 175,827 | 0.18 MB |
| `POSTAL 2/Paradise Lost/Textures/MRT_Hell.utx` | 38,457,996 | 38.46 MB |
| `POSTAL 2/Paradise Lost/Textures/MRT_Winter.utx` | 525,801 | 0.53 MB |
| `POSTAL 2/Paradise Lost/Textures/MrD_PL_Tex.utx` | 93,477,537 | 93.48 MB |
| `POSTAL 2/Paradise Lost/Textures/P2InteriorTex.utx` | 34,624,779 | 34.62 MB |
| `POSTAL 2/Paradise Lost/Textures/P2_Detail.utx` | 1,005,989 | 1.01 MB |
| `POSTAL 2/Paradise Lost/Textures/PHPostalBabes.utx` | 3,588,648 | 3.59 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-ApocConqEnd_T.utx` | 1,836,153 | 1.84 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-Brewery_T.utx` | 7,880,465 | 7.88 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-DetailsTex.utx` | 798,892 | 0.80 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-EmitterTex.utx` | 77,320 | 0.08 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-IntroTex.utx` | 45,796,049 | 45.80 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-KamekTex.utx` | 1,104,638 | 1.10 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-MarketSigns.utx` | 15,385,640 | 15.39 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-MarphyTex.utx` | 11,509,739 | 11.51 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-MarphyTex2.utx` | 219,258 | 0.22 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-Meadow_T.utx` | 4,090,789 | 4.09 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-MeshSkins.utx` | 18,924,058 | 18.92 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-MiscMeshTex.utx` | 3,411,158 | 3.41 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-NuclearWinter.utx` | 10,914,084 | 10.91 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-RainyFoliage.utx` | 122,719,070 | 122.72 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-Startup.utx` | 4,896,472 | 4.90 MB |
| `POSTAL 2/Paradise Lost/Textures/PL-TerrainHeightMaps.utx` | 26,030,609 | 26.03 MB |
| `POSTAL 2/Paradise Lost/Textures/PLAchievementIcons.utx` | 5,247,170 | 5.25 MB |
| `POSTAL 2/Paradise Lost/Textures/PLAnimalSkins.utx` | 5,245,256 | 5.25 MB |
| `POSTAL 2/Paradise Lost/Textures/PLBystanderSkins.utx` | 50,211,932 | 50.21 MB |
| `POSTAL 2/Paradise Lost/Textures/PLCharacterSkins.utx` | 52,080,454 | 52.08 MB |
| `POSTAL 2/Paradise Lost/Textures/PLFXSkins.utx` | 716,364 | 0.72 MB |
| `POSTAL 2/Paradise Lost/Textures/PLGuitarTex.utx` | 699,607 | 0.70 MB |
| `POSTAL 2/Paradise Lost/Textures/PLHud.utx` | 22,395,287 | 22.40 MB |
| `POSTAL 2/Paradise Lost/Textures/PLPickupTex.utx` | 875,223 | 0.88 MB |
| `POSTAL 2/Paradise Lost/Textures/PLVendingMenuTextures.utx` | 3,082,498 | 3.08 MB |
| `POSTAL 2/Paradise Lost/Textures/PLWeedwhackerTEX.utx` | 8,390,637 | 8.39 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_BucketTex.utx` | 350,245 | 0.35 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_Craptrap.utx` | 3,671,600 | 3.67 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_DaC.utx` | 28,074,943 | 28.07 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_ED_Tex.utx` | 1,378,584 | 1.38 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_Env.utx` | 63,931,858 | 63.93 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_Hart2.utx` | 61,315,038 | 61.32 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_MRTex.utx` | 8,199,500 | 8.20 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_PlaceholderTex.utx` | 648,880 | 0.65 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_Product.utx` | 262,522 | 0.26 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_Wester.utx` | 15,822,634 | 15.82 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_Win_1887_Tex.utx` | 699,843 | 0.70 MB |
| `POSTAL 2/Paradise Lost/Textures/PL_hart.utx` | 150,556,157 | 150.56 MB |
| `POSTAL 2/Paradise Lost/Textures/ProjectorTextures.utx` | 6,337,123 | 6.34 MB |
| `POSTAL 2/Paradise Lost/Textures/RevRobofactoryTEX.utx` | 180,980 | 0.18 MB |
| `POSTAL 2/Paradise Lost/Textures/RevSys.utx` | 90,533 | 0.09 MB |
| `POSTAL 2/Paradise Lost/Textures/RevTextures01.utx` | 8,777,213 | 8.78 MB |
| `POSTAL 2/Paradise Lost/Textures/RevTextures02.utx` | 1,903,511 | 1.90 MB |
| `POSTAL 2/Paradise Lost/Textures/RevWormTex.utx` | 2,796,748 | 2.80 MB |
| `POSTAL 2/Paradise Lost/Textures/RevolverTex.utx` | 1,705,545 | 1.71 MB |
| `POSTAL 2/Paradise Lost/Textures/SurfaceTypeTest.utx` | 878,869 | 0.88 MB |
| `POSTAL 2/Paradise Lost/Textures/Zo_Cmpd.utx` | 21,812,655 | 21.81 MB |
| `POSTAL 2/Paradise Lost/Textures/cocktex.utx` | 2,311,173 | 2.31 MB |
| `POSTAL 2/Paradise Lost/Textures/hart_Level_trans.utx` | 11,213,158 | 11.21 MB |
| `POSTAL 2/Paradise Lost/Textures/shockingextra.utx` | 743,508 | 0.74 MB |
| `POSTAL 2/Textures/AW7EDTex.utx` | 5,328,692 | 5.33 MB |
| `POSTAL 2/Textures/AW7Tex.utx` | 23,324,298 | 23.32 MB |
| `POSTAL 2/Textures/AW7_Bio.utx` | 2,426,190 | 2.43 MB |
| `POSTAL 2/Textures/AW7_EDZombies.utx` | 40,493,059 | 40.49 MB |
| `POSTAL 2/Textures/AWHUD.utx` | 525,470 | 0.53 MB |
| `POSTAL 2/Textures/AWWeaponSkins.utx` | 2,511,135 | 2.51 MB |
| `POSTAL 2/Textures/AW_Characters.utx` | 34,799,374 | 34.80 MB |
| `POSTAL 2/Textures/AW_Local.utx` | 5,428,095 | 5.43 MB |
| `POSTAL 2/Textures/AW_ProductName.utx` | 524,769 | 0.52 MB |
| `POSTAL 2/Textures/AW_Textures.utx` | 9,990,281 | 9.99 MB |
| `POSTAL 2/Textures/AchievementIcons.utx` | 18,759,445 | 18.76 MB |
| `POSTAL 2/Textures/AnimalSkins.utx` | 3,323,951 | 3.32 MB |
| `POSTAL 2/Textures/AprilTex.utx` | 2,754,211 | 2.75 MB |
| `POSTAL 2/Textures/BoltonSkins.utx` | 752,555 | 0.75 MB |
| `POSTAL 2/Textures/Boltons_Tex.utx` | 12,260,955 | 12.26 MB |
| `POSTAL 2/Textures/ButtonIcons.utx` | 7,211,990 | 7.21 MB |
| `POSTAL 2/Textures/ChamelHeadSkins.utx` | 10,062,500 | 10.06 MB |
| `POSTAL 2/Textures/ChamelHeadSkins2.utx` | 219,460 | 0.22 MB |
| `POSTAL 2/Textures/ChameleonSkins.utx` | 45,240,957 | 45.24 MB |
| `POSTAL 2/Textures/ChameleonSkins2.utx` | 8,482,942 | 8.48 MB |
| `POSTAL 2/Textures/ClassicIcons.utx` | 1,178,248 | 1.18 MB |
| `POSTAL 2/Textures/DLCBanner.utx` | 65,901 | 0.07 MB |
| `POSTAL 2/Textures/EDHud.utx` | 1,838,856 | 1.84 MB |
| `POSTAL 2/Textures/ED_WeaponSkins.utx` | 10,564,653 | 10.56 MB |
| `POSTAL 2/Textures/EasterTextures.utx` | 1,748,699 | 1.75 MB |
| `POSTAL 2/Textures/FallbackMaterials.utx` | 44,659 | 0.04 MB |
| `POSTAL 2/Textures/GameCustom.utx` | 524,788 | 0.52 MB |
| `POSTAL 2/Textures/GenFX.utx` | 2,192,504 | 2.19 MB |
| `POSTAL 2/Textures/HUDpack.utx` | 4,151,061 | 4.15 MB |
| `POSTAL 2/Textures/Halloweeen_Tex.utx` | 24,882,547 | 24.88 MB |
| `POSTAL 2/Textures/HammerTex.utx` | 918,196 | 0.92 MB |
| `POSTAL 2/Textures/Introbox_textures.utx` | 3,782,454 | 3.78 MB |
| `POSTAL 2/Textures/JW_textures.utx` | 13,547,497 | 13.55 MB |
| `POSTAL 2/Textures/JakeMatTest.utx` | 1,573,854 | 1.57 MB |
| `POSTAL 2/Textures/JakeWS.utx` | 3,216,257 | 3.22 MB |
| `POSTAL 2/Textures/Josh-textures.utx` | 42,503,784 | 42.50 MB |
| `POSTAL 2/Textures/MPArms.utx` | 1,750,498 | 1.75 MB |
| `POSTAL 2/Textures/MPSkins.utx` | 6,296,234 | 6.30 MB |
| `POSTAL 2/Textures/MP_FParms.utx` | 4,720,881 | 4.72 MB |
| `POSTAL 2/Textures/MP_misc.utx` | 9,031,223 | 9.03 MB |
| `POSTAL 2/Textures/MPfx.utx` | 10,147 | 0.01 MB |
| `POSTAL 2/Textures/MRT_Cave.utx` | 7,299,475 | 7.30 MB |
| `POSTAL 2/Textures/MRT_Easter.utx` | 11,368,869 | 11.37 MB |
| `POSTAL 2/Textures/MRT_Halloween.utx` | 5,596,555 | 5.60 MB |
| `POSTAL 2/Textures/MRT_Hell.utx` | 1,398,699 | 1.40 MB |
| `POSTAL 2/Textures/MRT_Stpatricks.utx` | 2,798,177 | 2.80 MB |
| `POSTAL 2/Textures/MRT_Valentine.utx` | 787,661 | 0.79 MB |
| `POSTAL 2/Textures/MaterialSwitches.utx` | 639 | 0.00 MB |
| `POSTAL 2/Textures/MovieTextures.utx` | 1,049,089 | 1.05 MB |
| `POSTAL 2/Textures/MpHUD.utx` | 263,923 | 0.26 MB |
| `POSTAL 2/Textures/Mp_teams.utx` | 5,551,130 | 5.55 MB |
| `POSTAL 2/Textures/P2Credits_Tex.utx` | 25,431,106 | 25.43 MB |
| `POSTAL 2/Textures/P2DevMat.utx` | 1,329,281 | 1.33 MB |
| `POSTAL 2/Textures/P2ETextures.utx` | 5,178,222 | 5.18 MB |
| `POSTAL 2/Textures/P2LookAndFeel.utx` | 374,147 | 0.37 MB |
| `POSTAL 2/Textures/P2Misc-Halloween.utx` | 11,939,035 | 11.94 MB |
| `POSTAL 2/Textures/P2Misc.utx` | 13,844,330 | 13.84 MB |
| `POSTAL 2/Textures/P2Misc_Full.utx` | 16,343,300 | 16.34 MB |
| `POSTAL 2/Textures/P2R_Tex_D.utx` | 16,839,334 | 16.84 MB |
| `POSTAL 2/Textures/P2_Optimized_TXT.utx` | 10,580,873 | 10.58 MB |
| `POSTAL 2/Textures/PB_MaterialSW.utx` | 1,493 | 0.00 MB |
| `POSTAL 2/Textures/PB_textures.utx` | 7,796,270 | 7.80 MB |
| `POSTAL 2/Textures/PL_Env.utx` | 24,373,713 | 24.37 MB |
| `POSTAL 2/Textures/Patch1_skins.utx` | 1,407,024 | 1.41 MB |
| `POSTAL 2/Textures/PostEd.utx` | 8,608,769 | 8.61 MB |
| `POSTAL 2/Textures/RWSProductTex.utx` | 10,796,969 | 10.80 MB |
| `POSTAL 2/Textures/ReopeningJune2016TEX.utx` | 15,943,525 | 15.94 MB |
| `POSTAL 2/Textures/RevSunTex.utx` | 93,289 | 0.09 MB |
| `POSTAL 2/Textures/STV-3.utx` | 18,963,945 | 18.96 MB |
| `POSTAL 2/Textures/STV-DMheight.utx` | 6,163,796 | 6.16 MB |
| `POSTAL 2/Textures/STV2.utx` | 17,538,513 | 17.54 MB |
| `POSTAL 2/Textures/Startup_HiRes.utx` | 1,575,513 | 1.58 MB |
| `POSTAL 2/Textures/StuffSkins.utx` | 6,340,287 | 6.34 MB |
| `POSTAL 2/Textures/Timb.utx` | 36,907,747 | 36.91 MB |
| `POSTAL 2/Textures/UWindowFonts.utx` | 1,757,882 | 1.76 MB |
| `POSTAL 2/Textures/Vend_ATF.utx` | 2,624,378 | 2.62 MB |
| `POSTAL 2/Textures/WeaponSkins.utx` | 9,402,967 | 9.40 MB |
| `POSTAL 2/Textures/WeaponSkins_Bloody.utx` | 1,837,936 | 1.84 MB |
| `POSTAL 2/Textures/Zo_AsylumTex.utx` | 4,655,836 | 4.66 MB |
| `POSTAL 2/Textures/Zo_Base.utx` | 15,444,037 | 15.44 MB |
| `POSTAL 2/Textures/Zo_BoneyardTex.utx` | 20,847,594 | 20.85 MB |
| `POSTAL 2/Textures/Zo_BridgeTex.utx` | 11,914,330 | 11.91 MB |
| `POSTAL 2/Textures/Zo_Cmpd.utx` | 22,336,997 | 22.34 MB |
| `POSTAL 2/Textures/Zo_CourtyardTex.utx` | 44,255 | 0.04 MB |
| `POSTAL 2/Textures/Zo_Greenbelt.utx` | 32,263,957 | 32.26 MB |
| `POSTAL 2/Textures/Zo_HellTex.utx` | 12,542,222 | 12.54 MB |
| `POSTAL 2/Textures/Zo_Highlands.utx` | 11,885,871 | 11.89 MB |
| `POSTAL 2/Textures/Zo_Industrial.utx` | 39,194,525 | 39.19 MB |
| `POSTAL 2/Textures/Zo_Lumber_Height.utx` | 10,916,730 | 10.92 MB |
| `POSTAL 2/Textures/Zo_MachinerySkins.utx` | 777,806 | 0.78 MB |
| `POSTAL 2/Textures/Zo_Mesh_Skins.utx` | 439,430 | 0.44 MB |
| `POSTAL 2/Textures/Zo_MineTex.utx` | 461,732 | 0.46 MB |
| `POSTAL 2/Textures/Zo_MonsoonTex.utx` | 4,324,462 | 4.32 MB |
| `POSTAL 2/Textures/Zo_Napalm.utx` | 5,759,774 | 5.76 MB |
| `POSTAL 2/Textures/Zo_PastureTex.utx` | 700,628 | 0.70 MB |
| `POSTAL 2/Textures/Zo_PoundTex.utx` | 2,924,637 | 2.92 MB |
| `POSTAL 2/Textures/Zo_Red_Tex.utx` | 7,128,895 | 7.13 MB |
| `POSTAL 2/Textures/Zo_Skies.utx` | 2,886,811 | 2.89 MB |
| `POSTAL 2/Textures/Zo_Smeg.utx` | 18,813,394 | 18.81 MB |
| `POSTAL 2/Textures/Zo_Tora_Height.utx` | 10,266,079 | 10.27 MB |
| `POSTAL 2/Textures/Zo_Town_Tex.utx` | 3,248,110 | 3.25 MB |
| `POSTAL 2/Textures/ben_skins.utx` | 6,097,290 | 6.10 MB |
| `POSTAL 2/Textures/buyscreen.utx` | 524,826 | 0.52 MB |
| `POSTAL 2/Textures/dj-proto.utx` | 2,154,764 | 2.15 MB |
| `POSTAL 2/Textures/hart_bookcasetex.utx` | 874,606 | 0.87 MB |
| `POSTAL 2/Textures/hospital-sw.utx` | 8,740,535 | 8.74 MB |
| `POSTAL 2/Textures/joshtest.utx` | 3,274 | 0.00 MB |
| `POSTAL 2/Textures/mex_height.utx` | 2,885,178 | 2.89 MB |
| `POSTAL 2/Textures/mex_pack1.utx` | 24,295,385 | 24.30 MB |
| `POSTAL 2/Textures/nathans.utx` | 4,052,338 | 4.05 MB |
| `POSTAL 2/Textures/p2fonts.utx` | 40,341,839 | 40.34 MB |
| `POSTAL 2/Textures/p2smallfonts.utx` | 1,147,302 | 1.15 MB |
| `POSTAL 2/Textures/redneck.utx` | 1,748,453 | 1.75 MB |
| `POSTAL 2/Textures/slaughterhouse-sw.utx` | 19,364,423 | 19.36 MB |
| `POSTAL 2/Textures/spew.utx` | 6,875,694 | 6.88 MB |
| `POSTAL 2/Textures/stv-height-1b.utx` | 9,671,922 | 9.67 MB |
| `POSTAL 2/Textures/tempheight.utx` | 131,541 | 0.13 MB |
| `POSTAL 2/Textures/xBloodAndGore.utx` | 2,198,874 | 2.20 MB |
| `POSTAL 2/Textures/xPatchTex.utx` | 9,530,721 | 9.53 MB |
| `POSTAL 2/Textures/xVendingTex.utx` | 4,892,980 | 4.89 MB |

### 2.3 `.ukx` 包 — 53 个，合计 205.9 MB

| 文件 | 字节 | 大小 |
|---|---:|---:|
| `POSTAL 2/Animations/AW7Characters.ukx` | 4,836,598 | 4.84 MB |
| `POSTAL 2/Animations/AW7_EDWeapons.ukx` | 1,577,808 | 1.58 MB |
| `POSTAL 2/Animations/AW7_Weapons.ukx` | 1,753,401 | 1.75 MB |
| `POSTAL 2/Animations/AWAnimals.ukx` | 1,142,764 | 1.14 MB |
| `POSTAL 2/Animations/AWCharacters.ukx` | 8,898,958 | 8.90 MB |
| `POSTAL 2/Animations/AWGary_Characters.ukx` | 1,045,608 | 1.05 MB |
| `POSTAL 2/Animations/AWWeaponAnim.ukx` | 1,300,610 | 1.30 MB |
| `POSTAL 2/Animations/AW_Heads.ukx` | 566,540 | 0.57 MB |
| `POSTAL 2/Animations/Animals.ukx` | 4,238,887 | 4.24 MB |
| `POSTAL 2/Animations/Characters.ukx` | 32,499,590 | 32.50 MB |
| `POSTAL 2/Animations/ED_Animations.ukx` | 509,078 | 0.51 MB |
| `POSTAL 2/Animations/ED_Weapons.ukx` | 6,770,608 | 6.77 MB |
| `POSTAL 2/Animations/EasterAnims.ukx` | 1,988,391 | 1.99 MB |
| `POSTAL 2/Animations/FP_Weapons.ukx` | 6,950,218 | 6.95 MB |
| `POSTAL 2/Animations/FUArms.ukx` | 560,755 | 0.56 MB |
| `POSTAL 2/Animations/Gary_Characters.ukx` | 10,726,703 | 10.73 MB |
| `POSTAL 2/Animations/Halloweeen_Anims.ukx` | 10,641,892 | 10.64 MB |
| `POSTAL 2/Animations/Krotchy_Characters.ukx` | 6,882,785 | 6.88 MB |
| `POSTAL 2/Animations/MP_Characters.ukx` | 2,166,592 | 2.17 MB |
| `POSTAL 2/Animations/MP_Gary_Characters.ukx` | 693,016 | 0.69 MB |
| `POSTAL 2/Animations/MP_Mesh_Characters.ukx` | 488,374 | 0.49 MB |
| `POSTAL 2/Animations/MP_Strippers.ukx` | 1,555,885 | 1.56 MB |
| `POSTAL 2/Animations/MP_Weapons.ukx` | 13,875,531 | 13.88 MB |
| `POSTAL 2/Animations/MoreCharacters.ukx` | 1,540,689 | 1.54 MB |
| `POSTAL 2/Animations/MoreHeads.ukx` | 267,207 | 0.27 MB |
| `POSTAL 2/Animations/Nicks_CatSilencer.ukx` | 134,987 | 0.13 MB |
| `POSTAL 2/Animations/P2R_Anims_D.ukx` | 1,198,114 | 1.20 MB |
| `POSTAL 2/Animations/Patch1_FP_Weapons.ukx` | 598,495 | 0.60 MB |
| `POSTAL 2/Animations/ReopeningJune2016Anim.ukx` | 197,560 | 0.20 MB |
| `POSTAL 2/Animations/StPatricksAnim.ukx` | 332,432 | 0.33 MB |
| `POSTAL 2/Animations/heads.ukx` | 2,050,934 | 2.05 MB |
| `POSTAL 2/Animations/xEDAnims.ukx` | 509,078 | 0.51 MB |
| `POSTAL 2/Paradise Lost/Animations/ED_WeaponsToo.ukx` | 149,923 | 0.15 MB |
| `POSTAL 2/Paradise Lost/Animations/Hellgate.ukx` | 5,213,106 | 5.21 MB |
| `POSTAL 2/Paradise Lost/Animations/LawmanCharacters.ukx` | 896,114 | 0.90 MB |
| `POSTAL 2/Paradise Lost/Animations/MrD_PL_Anims.ukx` | 12,295,226 | 12.30 MB |
| `POSTAL 2/Paradise Lost/Animations/PL-IntroAnims.ukx` | 789,512 | 0.79 MB |
| `POSTAL 2/Paradise Lost/Animations/PLAnimals.ukx` | 2,594,026 | 2.59 MB |
| `POSTAL 2/Paradise Lost/Animations/PLBucket.ukx` | 657,695 | 0.66 MB |
| `POSTAL 2/Paradise Lost/Animations/PLCharacters.ukx` | 32,350,923 | 32.35 MB |
| `POSTAL 2/Paradise Lost/Animations/PLFUArms.ukx` | 560,755 | 0.56 MB |
| `POSTAL 2/Paradise Lost/Animations/PLHeads.ukx` | 3,192,077 | 3.19 MB |
| `POSTAL 2/Paradise Lost/Animations/PLWeedwhackerMESH.ukx` | 1,367,486 | 1.37 MB |
| `POSTAL 2/Paradise Lost/Animations/PL_Katana_Anims.ukx` | 874,676 | 0.87 MB |
| `POSTAL 2/Paradise Lost/Animations/PL_LavaLamp.ukx` | 488,544 | 0.49 MB |
| `POSTAL 2/Paradise Lost/Animations/PL_Revolver_Mesh.ukx` | 1,497,616 | 1.50 MB |
| `POSTAL 2/Paradise Lost/Animations/PL_Weapons_Anims.ukx` | 522,023 | 0.52 MB |
| `POSTAL 2/Paradise Lost/Animations/PL_Win_1887.ukx` | 758,382 | 0.76 MB |
| `POSTAL 2/Paradise Lost/Animations/PLshockingExtras.ukx` | 9,620,819 | 9.62 MB |
| `POSTAL 2/Paradise Lost/Animations/RevAnim.ukx` | 612,911 | 0.61 MB |
| `POSTAL 2/Paradise Lost/Animations/RevRobofactoryAnims.ukx` | 2,164,251 | 2.16 MB |
| `POSTAL 2/Paradise Lost/Animations/RevWormAnim.ukx` | 496,793 | 0.50 MB |
| `POSTAL 2/Paradise Lost/Animations/hart.ukx` | 278,033 | 0.28 MB |

### 2.4 其它资源类型汇总

| 扩展名 | 文件数 | 大小 | 说明 |
|---|---:|---:|---|
| `.int` | 202 | 0.3 MB | Unreal 包加载配置 (PackageName.int) |
| `.utx` | 184 | 2109.1 MB |  |
| `.jpg` | 184 | 0.6 MB | Steam 成就图标 |
| `.fuk` | 155 | 1132.7 MB | 地图（POSTAL 2 把 .ut2 改名为 .fuk，RWS 的恶趣味） |
| `.usx` | 110 | 1008.8 MB | 静态网格包 |
| `.uax` | 78 | 1667.0 MB | 声音包 |
| `.ogg` | 59 | 97.3 MB | 音乐 |
| `.ukx` | 53 | 205.9 MB |  |
| `.u` | 50 | 26.6 MB |  |
| `.roq` | 18 | 347.2 MB | 过场动画 (RoQ) |
| `.so` | 12 | 24.2 MB | Linux 动态库 |
| `.ka` | 11 | 0.8 MB | Karma 物理数据 |
| `.ini` | 10 | 9.3 MB | Default.ini / DefUser.ini / Version.ini 等 |
| `.kaw` | 5 | 0.0 MB | Karma 物理配置 |
| `.txt` | 4 | 0.0 MB | steam_appid.txt |
| `.1` | 4 | 9.8 MB |  |
| `.bmp` | 2 | 1.0 MB | 启动画面 |
| `.json` | 2 | 0.1 MB | Steam 成就定义 |
| `.me` | 2 | 0.0 MB | 空文件 (0 B) |
| `.sh` | 2 | 0.2 MB | run.sh / uninstall.sh |
| `.postal 2/paradise lost/system/paradiselost-bin` | 1 | 54.1 MB |  |
| `.postal 2/system/postal2-bin` | 1 | 54.1 MB |  |
| `.0` | 1 | 4.6 MB |  |
| `.png` | 1 | 0.1 MB | 图标 |

补充：`POSTAL 2/Cache/punch.me` 与 `POSTAL 2/Paradise Lost/Cache/punch.me` 为 0 字节占位；`POSTAL 2/EmptySteamDepot/` 是空目录。

## 3. 缺什么

| 缺失项 | 状态 | 影响 |
|---|---|---|
| **游戏本体（已安装）** | ❌ 只有 `.run` 安装包，磁盘上没有解包后的 `POSTAL 2/` 目录 | 无法直接反编译/替换 `.u`；需先决定解包到哪里 |
| **官方 v1407 源码** | ❌ 完全没有 | 无法对照原始 UnrealScript；v1407 是 POSTAL 2 经典零售/源码版本，与包内 v5100（Steam 周年更新版）差异很大 |
| UnrealScript 源文件 `.uc` | ❌ 0 个 | 所有 `.u` 都是编译后的字节码 |
| 工程/构建文件 | ❌ 无 `.sln` `.vcxproj` `.mak` `Makefile` | 无构建系统 |
| `ucc` / `make` / 可执行 `UnrealEd` | ❌ 无（仅 `UnrealEd.u` 存根） | 无法编译 `.uc` 或重新烘焙包 |
| `.ut2` 地图 | ❌ 0 个（地图全部为 `.fuk`，155 个） | 常规 UE2 工具链需改名/适配才能识别 |
| `Postal2.u` | ❌ 不存在（主逻辑在 `Postal2Game.u`，3.9 MB） | 按老版本经验找 `Postal2.u` 会找不到 |
| 版本说明 / 变更日志 | ❌ 包内无 readme / changelog | 版本只能靠安装包名 `v5100` 判断 |
| 校验清单 | ❌ 无 md5 / sha | 无法验证解包完整性 |

**可以确认存在的**：完整可运行的 Linux 原生客户端（`postal2-bin` + 全部资源包）、Paradise Lost DLC 完整资源、Steam 模拟层。也就是说：**这是“能玩的数据”，不是“能改的源码工程”**。

## 4. 建议的下一步（待确认）

1. **确定解包位置**：解到本项目目录（如 `./game/`）还是系统目录 / `~/.local/share`？解包额外占用 **6.75 GB**。
2. 解包命令（届时再执行，本次未运行）：`7z x postal_2_v5100.run -o./game`（`7z` 可直接处理自解压包，无需手动跳过 750 行 sh 头）。
3. **取 v1407 源码**：需单独获取（官方 2003 年随游戏发布的源码包 / 镜像站）。请确认你手上有没有，或指定来源。
4. **反编译路线**：v5100 的 `.u` 若要还原为 `.uc`，需要 `ucc` + 匹配的 UE2 分支（POSTAL 2 ≈ UE2.5/2003）；须先比对 v1407 与 v5100 的引擎版本，否则字节码 opcode 可能不匹配。

---

*本文件由只读盘点生成；除本 `inventory.md` 外未创建、修改或安装任何内容。*
