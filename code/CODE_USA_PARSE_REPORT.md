# 代码层第 4 步 — `~/.lgp/postal2/Save/Save20.usa` 与 `Save21.usa` 纯静态 UE2 包解析报告

**日期**：2026-12-25  
**工程根**：`/home/ou/Projects/postal_rebuilt`  
**上游**：`https://github.com/wxm0394/postal2` main  
**fork 分支**：`rebuild/stp-ucc-trial`，HEAD `1672706a`（第 4 步口径/范围返修，工作树干净，已推送）
**产出目录**：`code/`（本报告 + 伴随 6 个 CSV：3 个汇总表 + 3 个逐项包表）
**只读边界**：`.usa` 原件只读，解析只在副本 `/tmp/opencode/usa_step4/Save20.usa`、`Save21.usa` 上做；**不启动游戏；不改 `game/`、`rebuild/`、`native/`、`runtime/`、`code/` 已有文件；产出仅写 `code/` 新文件**。`runtime/` 下 step7 证据为未跟踪文件，提交时不纳入。  
**伴随 CSV**：`code/usa_package_structure.csv`（2 数据行 / 34 列）、`code/usa_object_table.csv`（49 数据行 / 12 列）、`code/usa_gamestate_properties.csv`（45 数据行 / 18 列，含 4 行缺失项）；逐项包表见 `code/usa_names_full.csv`、`code/usa_exports_full.csv`、`code/usa_imports_full.csv`。  
**证据等级**（四级）：`符号表实锤`（包头/导出表/导入表/名称表按 UELib 1.12.0 实读，二进制对账）、`包字节实读`（属性 tag 流逐字节解码、全文件字节搜索）、`脚本实锤（file:line）`（`rebuild/` `.uc` 源码逐行）、`未验证`（需运行时/UCC 编译/存档授权才能闭合）。  
**结论标证据等级；计数对账；CSV 含逗号字段加双引号、字段数=表头、无 BOM、交付前脚本自检。**

---

## 0. 结论速览（TL;DR）

| 题眼 | 判定 | 等级 |
|---|---|---|
| 包结构/计数对账 | Save20 Version 118/2、Names 19842@64、Imports 6173、Exports 12011@16097664、GUID `44FA50…`；Save21 Names 19822@64、Imports 6178、Exports 12010@15999407、GUID `4D8A17…`；names/serial/export-table 三区无 gap/overlap，export 表 size 汇总与文件尾严格对齐 | 符号表实锤+包字节实读 |
| `GameStateVariables` 落盘 | **两存档均未落盘**：names 表 0 次出现 `GameStateVariables`/`DynamicGameStateVariable`/`VarName`/`bDayOnly`；AWGameState tag 流无该属性；UE2 空动态数组 == 默认值时不写入 tag 流、对应名称不进入包 names 表 | 包字节实读 + 脚本实锤 |
| `RevealedErrands`/`RevealedLocationTex` | 两存档均解码为 count=3，3 个 `SErrand`：`(Day=0,Errand=0)` 空 struct 仅 None、`(Day=0,Errand=1)`、`(Day=0,Errand=2)`；`Day=0` 为默认值省略；两数组内容一致 | 包字节实读 |
| Inventory 链（存档内） | Save20 12 项 `MoneyInv22→MapInv0→StatInv0→HandsAmmoInv147→CellPhoneWeapon114→CellPhoneAmmoInv114→HandsWeapon147→UrethraWeapon1→UrethraAmmoInv147→FootAmmoInv1→MatchesWeapon1→MatchesAmmoInv1`；Save21 12 项 `MatchesAmmoInv2→MatchesWeapon2→FootAmmoInv2→UrethraAmmoInv194→UrethraWeapon2→HandsWeapon194→CellPhoneAmmoInv154→CellPhoneWeapon154→HandsAmmoInv194→StatInv1→MapInv1→MoneyInv26`；所有项 Owner/Instigator 指向对应 `AWPostalDude`，Tag=类名，bNetDirty=true；Money Amount=20.0，UrethraAmmoInv AmmoAmount=20 | 包字节实读 |
| Inventory 与第 6/7 步 21 项清点对照 | Save21 链的前 12 项与第 7 步作弊注入的 21 项中前 12 项**同名同序完全一致**；额外 9 项（MachineGunWeapon12、MachineGunBulletAmmoInv12、GrenadeWeapon0、GrenadeAmmoInv0、catinv0、CrackInv0、NewspaperInv0、PistolWeapon35、PistolBulletAmmoInv35）是 Save21 10:33:57 autosave 之后作弊注入，**不在 Save20/21 中** | 包字节实读 + 运行时日志对照 |
| Money/Cat 例外 | MoneyInv(Amount=20) 脚本例外 spawn `MoneyPickup0`（AmountToAdd=20、bPersistent=True、DropperController=AWDudePlayer2），自身随后销毁，pickup 后续 `bDeleteMe=True`；catinv0(Amount=1) 脚本例外 spawn 活体 `CatPawn0`+`AWCatController3`，随后 CatPawn0 `bDeleteMe=True`/同址 `CatExplosion0`；两者皆为脚本层例外，非原生守恒 | 包字节实读 + 运行时 step7 实测（推断） |
| GUR 逐项更新 | GUR-001/003/006/007/009/026/046/047/061/067/087 均给出证据更新/建议口径，**GUR 权威登记表未修改**；仍黑盒项：`UPendingLevel` 构造/填充与原生 inventory 转移（GUR-061 权威行 issue）、原生库存一对一身份守恒（GUR-003/046/067）、全部 183 inventory 类逐类序列化（GUR-007）、Per-property 实际写入字节的全类覆盖（GUR-001，核心字段已证、全类仍黑盒）、KParams PreSaveGame 交换排他语义（GUR-009）、死亡掉落全子系统守恒（GUR-087） | 见 §8 |

---

## 1. 范围、方法与证据等级

### 1.1 分析对象
- 被解析副本：`/tmp/opencode/usa_step4/Save20.usa`（16,323,110 B，sha256 `c7a937…`）与 `Save21.usa`（16,224,813 B，sha256 `2d916c…`），与原件 `~/.lgp/postal2/Save/` sha256 严格一致，只读。
- 包表导出：UELib 1.12.0 `helper/UsaHelper.dll` 导出至 `dump20/`、`dump21/`（`header.txt`、`names.tsv`、`imports.tsv`、`exports.tsv`）。
- 属性 tag 解析：`parse_tags.py`（UE1 风格未重构标签：`Name` compact index + 1 字节 `info`，低 4 位类型、0x70 位 size pack、0x80 位 bool 值或数组索引；`StructProperty` 额外跟 `StructName` compact index）配合 `inspect_obj.py`（跳过 `HasStack` 17 字节 `UStateFrame` 前缀：Save20 `ca 18 ca 18 02 01 00 00 00 00 00 00 00 00 00 00 81`，Save21 `cc 18 cc 18 02 01 00 00 00 00 00 00 00 00 00 00 81`，之后才是属性 tag 流）。

### 1.2 `.usa` 版本与标签格式
- `.usa` 版本 `118/2` 使用 **UE1 风格未重构属性标签**，非 UE3 固定标签格式：
  - `Name`：compact index（FName 索引，0 为 None 终止符）
  - 1 字节 `info`：低 4 位类型（1=Byte,2=Int,3=Bool,4=Float,5=Object,6=Name,8=Class,9=Array,10=Struct…），0x70 位 size pack（0x00=1B,0x10=2B,0x20=4B,0x30=12B,0x40=16B,0x50=1B 自定义,0x60=2B,0x70=4B），0x80 位 bool 值或数组索引
  - `StructProperty` 额外跟 `StructName` compact index
- `HasStack`（0x02000000）对象带 16 字节 `UStateFrame` + 1 字节 `ReadIndex()` Offset 前缀（AWGameState 实际前缀 17 字节），之后才是属性 tag 流。

### 1.3 前 3 步已定死结论（本步不推翻，仅验证）
- `CPF_Travel` 仅是类属性元数据，不写入存档 tag，也不参与保存/加载/导出判定（第 2 步 `CODE_GAMESTATE_TRAVEL_REPORT.md` §3.3）；存档中实际是否出现 `GameStateVariables` 及其成员值**按序列化字节验证**（本步）。
- 保存路径 `UStruct::SerializeTaggedProperties` 仅按 Native/Transient/Deprecated 与 `Identical` 默认值比较跳过，**不检查 `CPF_Travel`**；`GameStateVariables` 为空动态数组且等于默认空数组时会被省略。

---

## 2. 包结构与计数对账

### 2.1 包头实读（`header.txt`）

| 字段 | Save20.usa | Save21.usa |
|---|---|---|
| File | Save20.usa | Save21.usa |
| Version | 118/2 | 118/2 |
| PackageFlags | 0x1 | 0x1 |
| NameCount | 19842 | 19822 |
| NameOffset | 64 | 64 |
| ExportCount | 12011 | 12010 |
| ExportOffset | 16097664 | 15999407 |
| ImportCount | 6173 | 6178 |
| ImportOffset | 16036122 | 15937815 |
| DependsOffset | 0 | 0 |
| HeritageCount | 0 | 0 |
| GUID | `44FA503211F1FD11007FB7AB59A20101` | `4D8A171411F1FE79007FD8BF0F9E0101` |
| Generations | 1 | 1 |
| Gen ExportCount | 12011 | 12010 |
| Gen NameCount | 19842 | 19822 |
| Gen NetObjectCount | 0 | 0 |
| NamesLoaded | 19842 | 19822 |
| ImportsLoaded | 6173 | 6178 |
| ExportsLoaded | 12011 | 12010 |

### 2.2 数据区无 gap/overlap 对账

| 区域 | Save20 字节范围 | Save20 字节数 | Save21 字节范围 | Save21 字节数 |
|---|---|---|---|---|
| Names 表 | 64 .. 430088 | 430,024 | 64 .. 430269 | 430,205 |
| Serial 数据 | 430088 .. 16036122 | 15,606,034 | 430269 .. 15937815 | 15,507,546 |
| Export 表 | 16097664 .. 16323110 | 225,446（size 汇总） | 15999407 .. 16224813 | 225,406（size 汇总） |
| 文件总大小 | 16,323,110 | — | 16,224,813 | — |

- names 结束（430088 / 430269）= serial 数据起点：**无 gap/overlap**
- serial 数据结束（16036122 / 15937815）< export 表起点（16097664 / 15999407）：中间为导入表区，与 ImportOffset 一致
- 12011 / 12010 个 export 条目 `serial_offset`/`serial_size` 跨度无 overlap、无 gap，最大结束边界与文件尾/export 表边界严格对齐

**对账结论**：两存档包结构内部自洽，export 表 size 汇总（225446 / 225406）与导出表尾对齐，可基于 exports.tsv 可靠定位每个对象的序列化数据。

---

## 3. 关键对象定位（对象表摘要）

完整对象表见 `code/usa_object_table.csv`（49 行，涵盖两存档全部关键对象）。核心定位：

| 对象 | Save20 export/offset/size | Save21 export/offset/size | 备注 |
|---|---|---|---|
| `LevelInfo0` | exp 0 / 430088 / 828 | exp 0 / 430269 / 828 | 世界级信息，GameState.Level 指向 |
| `DefaultPhysicsVolume0` | exp 1 / 430916 / 131 | exp 1 / 431097 / 131 | GameState.PhysicsVolume 指向 |
| `AWPostalDude1/2` | exp 361 / 3118356 / 555 | exp 360 / 3119703 / 548 | 玩家 Pawn，GameState.Instigator |
| `AWDudePlayer1/2` | exp 867 / 3347730 / 354 | exp 855 / 3346862 / 311 | 玩家控制器，Pawn=对应 PostalDude |
| `GameSinglePlayer0/1` | exp 1721 / 3767782 / 1226 | exp 1814 / 3797422 / 1140 | 游戏单人实例 |
| `AWGameState1/2` | exp 3251 / 4038653 / 179 | exp 3254 / 4038779 / 209 | **GameState 核心对象，见 §4** |

`AWGameState.CurrentClothes` 在存档中是 **ObjectProperty 类引用** `Inventory.DudeClothesInv`（Save20 import -4751/idx 4750，Save21 import -4750/idx 4749），**不是实例**；`P2Player.CurrentClothes` 本身未在 `AWDudePlayer` tag 流中出现（GUR-006 仍未验证）。`CurrentClothes` 字符串仅出现在 `MyLevel`（Engine.Level）序列化数据中（Save20 @442093、Save21 @443540），与 GameState 无关。

---

## 4. GameState 属性表与 `GameStateVariables` 缺失

### 4.1 AWGameState 属性完整表（逐字节解码）

完整表见 `code/usa_gamestate_properties.csv`（45 数据行 / 18 列，含 4 行缺失项）。核心差异：

| 属性 | Save20 `AWGameState1` | Save21 `AWGameState2` |
|---|---|---|
| `RevealedErrands` | Array count=3（见 §4.2） | Array count=3（见 §4.2） |
| `RevealedLocationTex` | Array count=3 | Array count=3 |
| `bFirstLevelOfGame` | true | true |
| `bFirstLevelOfDay` | true | true |
| `CurrentClothes` | `Class'Inventory.DudeClothesInv'` | `Class'Inventory.DudeClothesInv'` |
| `GameDifficulty` | 5 | 5 |
| `TimeElapsed` | 55.2430954 | **（无）** |
| `TimeStart` | (228290, 56150, 759) | (228292, 37715, 466) |
| `PreTravelTime` | **（无）** | (228292, 38024, 561) |
| `RandSeed` | 49522 | 36644 |
| `bNetDirty` | true | true |
| `Tag` | "AWGameState" | "AWGameState" |
| `Level` | LevelInfo0 (exp 0) | LevelInfo0 (exp 0) |
| `Instigator` | AWPostalDude1 (exp 361) | AWPostalDude2 (exp 360) |
| `Region`/`PhysicsVolume`/`Location`/`Rotation`/`bScriptInitialized` | 同结构 | 同结构 |
| 附加（Save21 独有） | — | `LastWeaponOffsetHands=2`、`LastSelectedInventoryGroup=103`、`LastSelectedInventoryOffset=53` |

- Save20 有 `TimeElapsed` 无 `PreTravelTime`；Save21 有 `PreTravelTime` 无 `TimeElapsed` —— 与 run5/run6 Save20=QuickSave、Save21=day-start autosave 的口径一致（Save21 在进入 loading zone 前记录了 PreTravelTime）。
- `AWGameState` 对象 flags `34013185`（`RF_Public|RF_Transactional|RF_...` 组合，非 travel 相关），`HasStack` 前缀 17 字节，None 终止符分别 @178（Save20，size 179）和 @208（Save21，size 209），与 `serial_size` 严格一致。

### 4.2 `RevealedErrands` / `RevealedLocationTex` 解码

两存档两数组的 18 字节值完全一致结构：
- `03` = compact count=3
- 3 个 `SErrand` tagged struct（UE1 结构属性，首元素为空 struct 仅 None 终止符）：
  1. `(Day=0, Errand=0)`：空 struct，仅 None，`Day=0` 为默认值省略（故 `Day` 不在 names 表）
  2. `(Day=0, Errand=1)`
  3. `(Day=0, Errand=2)`

Save20 payload 名索引字节为 `7c 0d 22`（`Errand` 名索引），Save21 为 `7b 0d 22`（names 表索引差 1，两存档 names 表略微差异），其余字节完全一致。

**结论**：`RevealedErrands`/`RevealedLocationTex` 已落盘并完整解码，3 个 errand 分别为 Day=0/Errand 0/1/2，`Day=0` 为默认省略；与 `rebuild/Postal2Game/Classes/GameState.uc:196-197` `SErrand` 声明及 `RevealedErrands`/`RevealedLocationTex` 一致。

### 4.3 `GameStateVariables` 缺失 —— 强证据结论

| 检查 | Save20 | Save21 |
|---|---|---|
| names 表含 `GameStateVariables` | 0 次 | 0 次 |
| names 表含 `DynamicGameStateVariable` | 0 次 | 0 次 |
| names 表含 `VarName` | 0 次 | 0 次 |
| names 表含 `bDayOnly` | 0 次 | 0 次 |
| 全文件字节搜索 `GameStateVariables` | 0 次 | 0 次 |
| 全文件字节搜索 `DynamicGameStateVariable` | 0 次 | 0 次 |
| AWGameState tag 流含 `GameStateVariables` | 无 | 无 |

**结论（包字节实读+脚本实锤，最高等级）**：`GameStateVariables` **未在两存档中落盘**。机制与第 2 步静态/反汇编推断完全一致：UE2 空动态数组等于默认值时属性不写入 tag 流、对应名称不进入包 names 表；两存档一致；`CPF_Travel` 不对应 tag 流内任何 flag，缺失**不是** travel 剥离。`DynamicGameStateVariable` 及其四成员 `VarName`/`Value`/`sValue`/`bDayOnly` 亦不在 names 表，与第 2 步 `rebuild/Postal2Game/Classes/GameState.uc:526-532` `var travel` 成员（rebuild 已去 travel，ref 保留）不矛盾——travel 只影响文本导出（ExportTravel），不影响二进制存档的省略规则。

`CurrentClothes`：`GameState.uc:367` `var travel class<Inventory> CurrentClothes;` 以 ObjectProperty 类引用落盘（`Inventory.DudeClothesInv`），`P2Player.uc:175` `var class<Inventory> CurrentClothes;` 本身未在 `AWDudePlayer` tag 流出现，由 `GameState.PostTravel` §1677 `p2p.CurrentClothes = CurrentClothes` 恢复（GUR-006 仍保留“未定位专门序列化语句”）。

---

## 5. Inventory 链全遍历（存档内，12 项）

### 5.1 Save20（头 `MoneyInv22`，exp 3253）

| # | 对象 | 类 | export | 关键属性 | next |
|---|---|---|---|---|---|
| 0 | `MoneyInv22` | `Inventory.MoneyInv` | 3253 | Amount=20.0, bNetDirty=true, Tag=MoneyInv | MapInv0 |
| 1 | `MapInv0` | `Inventory.MapInv` | 2330 | bNetDirty=true, Tag=MapInv (InventoryGroup=103, GroupOffset=53 为 class default) | StatInv0 |
| 2 | `StatInv0` | `Inventory.StatInv` | 3254 | bNetDirty=true, Tag=StatInv (Amount=0 默认省略) | HandsAmmoInv147 |
| 3 | `HandsAmmoInv147` | `Inventory.HandsAmmoInv` | 1591 | bNetDirty=true, Tag=HandsAmmoInv | CellPhoneWeapon114 |
| 4 | `CellPhoneWeapon114` | `Inventory.CellPhoneWeapon` | 3256 | AmmoType=CellPhoneAmmoInv114, bNetDirty=true | CellPhoneAmmoInv114 |
| 5 | `CellPhoneAmmoInv114` | `Inventory.CellPhoneAmmoInv` | 2331 | bNetDirty=true, Tag=CellPhoneAmmoInv | HandsWeapon147 |
| 6 | `HandsWeapon147` | `Inventory.HandsWeapon` | 2332 | AmmoType=HandsAmmoInv147, bNetDirty=true | UrethraWeapon1 |
| 7 | `UrethraWeapon1` | `Inventory.UrethraWeapon` | 2333 | AmmoType=UrethraAmmoInv147, bNetDirty=true | UrethraAmmoInv147 |
| 8 | `UrethraAmmoInv147` | `Inventory.UrethraAmmoInv` | 2334 | AmmoAmount=20, bNetDirty=true | FootAmmoInv1 |
| 9 | `FootAmmoInv1` | `Inventory.FootAmmoInv` | 2335 | bNetDirty=true, Tag=FootAmmoInv | MatchesWeapon1 |
| 10 | `MatchesWeapon1` | `Inventory.MatchesWeapon` | 3258 | AmmoType=MatchesAmmoInv1, bNetDirty=true | MatchesAmmoInv1 |
| 11 | `MatchesAmmoInv1` | `Inventory.MatchesAmmoInv` | 2336 | bNetDirty=true, Tag=MatchesAmmoInv | None（链尾） |

### 5.2 Save21（头 `MatchesAmmoInv2`，exp 2336）

| # | 对象 | 类 | export | 关键属性 | next |
|---|---|---|---|---|---|
| 0 | `MatchesAmmoInv2` | `Inventory.MatchesAmmoInv` | 2336 | bNetDirty=true, Tag=MatchesAmmoInv | MatchesWeapon2 |
| 1 | `MatchesWeapon2` | `Inventory.MatchesWeapon` | 3253 | AmmoType=MatchesAmmoInv2, bNetDirty=true | FootAmmoInv2 |
| 2 | `FootAmmoInv2` | `Inventory.FootAmmoInv` | 2335 | bNetDirty=true, Tag=FootAmmoInv | UrethraAmmoInv194 |
| 3 | `UrethraAmmoInv194` | `Inventory.UrethraAmmoInv` | 2334 | AmmoAmount=20, bNetDirty=true | UrethraWeapon2 |
| 4 | `UrethraWeapon2` | `Inventory.UrethraWeapon` | 2333 | AmmoType=UrethraAmmoInv194, bNetDirty=true | HandsWeapon194 |
| 5 | `HandsWeapon194` | `Inventory.HandsWeapon` | 2332 | AmmoType=HandsAmmoInv194, bNetDirty=true | CellPhoneAmmoInv154 |
| 6 | `CellPhoneAmmoInv154` | `Inventory.CellPhoneAmmoInv` | 2331 | bNetDirty=true, Tag=CellPhoneAmmoInv | CellPhoneWeapon154 |
| 7 | `CellPhoneWeapon154` | `Inventory.CellPhoneWeapon` | 3252 | AmmoType=CellPhoneAmmoInv154, bNetDirty=true | HandsAmmoInv194 |
| 8 | `HandsAmmoInv194` | `Inventory.HandsAmmoInv` | 1591 | bNetDirty=true, Tag=HandsAmmoInv | StatInv1 |
| 9 | `StatInv1` | `Inventory.StatInv` | 3251 | bNetDirty=true, Tag=StatInv (Amount=0 默认省略) | MapInv1 |
| 10 | `MapInv1` | `Inventory.MapInv` | 2330 | bNetDirty=true, Tag=MapInv (InventoryGroup=103, GroupOffset=53 为 class default) | MoneyInv26 |
| 11 | `MoneyInv26` | `Inventory.MoneyInv` | 3250 | Amount=20.0, bNetDirty=true, Tag=MoneyInv | None（链尾） |

### 5.3 共性
- 两存档各 12 项，所有项 `Owner`/`Instigator` 指向对应 `AWPostalDude1/2`，`Tag`=类名，`bNetDirty=true`，`bScriptInitialized=true`。
- `MoneyInv` Amount=20.0（两存档一致）；`UrethraAmmoInv` AmmoAmount=20（两存档一致）；武器带 `AmmoType` 交叉引用；`StatInv`/`MapInv` 无 Amount（默认 0 省略）。
- 两存档 Inventory 类集合相同（Money/Map/Stat/HandsAmmo/CellPhoneWeapon/CellPhoneAmmo/HandsWeapon/UrethraWeapon/UrethraAmmo/FootAmmo/MatchesWeapon/MatchesAmmo），但**实例名与链顺序不同**：Save20 链头 `MoneyInv22`，Save21 链头 `MatchesAmmoInv2`；Save20 `Weapon=HandsWeapon147`，Save21 `Weapon=HandsWeapon194`；Save20 `SelectedItem=MapInv0`，Save21 `SelectedItem=MapInv1`。

---

## 6. Inventory 与第 6/7 步 21 项清点对照

### 6.1 21 项库存构成（运行时 step7，作弊注入）

`runtime/logs/run5.log` 第 1090–1111 行 `CheatUsed: IWant ...` 注入的 21 项（位于 Save21 10:33:57 autosave 之后）：
1. MatchesAmmoInv2、2. MatchesWeapon2、3. FootAmmoInv2、4. UrethraAmmoInv194、5. UrethraWeapon2、6. HandsWeapon194、7. CellPhoneAmmoInv154、8. CellPhoneWeapon154、9. HandsAmmoInv194、10. StatInv1、11. MapInv1、12. MoneyInv26（以上 12 项 = Save21 链全部）
13. MachineGunWeapon12、14. MachineGunBulletAmmoInv12、15. GrenadeWeapon0、16. GrenadeAmmoInv0、17. catinv0、18. CrackInv0、19. NewspaperInv0、20. PistolWeapon35、21. PistolBulletAmmoInv35（额外 9 项，作弊注入）

### 6.2 对照结论
- Save21 链的 12 项与注入 21 项中的前 12 项**同名同序完全一致**，验证了 Save21 即为 step7 10:33:57 autosave（sha `2d916c…` 与 `runtime/logs/step7_save_stat_sha.txt` 一致）。
- 额外 9 项 **不在 Save20/21 中**（names 表 0 次出现 `MachineGunWeapon`/`GrenadeWeapon`/`catinv`/`CrackInv`/`NewspaperInv`/`PistolWeapon` 作为 export 实例；全文件字节搜索亦无），属 Save21 10:33:57 autosave 之后作弊注入，本步 `.usa` 静态解析不覆盖。
- Save20 链 12 项与 Save21 类相同但实例名/顺序不同（Save20 无 MatchesAmmoInv2 作链头，改为 MoneyInv22），反映两次存档时刻的不同默认库存分布。

### 6.3 Money/Cat 例外（运行时 step7 实测，对照存档内落盘值）

| 例外 | 存档内落盘值 | step7 运行时去向 | 等级 |
|---|---|---|---|
| MoneyInv(Amount=20) | Save20 `MoneyInv22` 20.0、Save21 `MoneyInv26` 20.0 | `P2PowerupInv.DropFrom` Money 例外（Dude Health<=0 但 `!Self.IsA('MoneyInv')` 不 return）→ spawn `MoneyPickup0`（AmountToAdd=20、bPersistent=True、DropperController=AWDudePlayer2）→ 自身 `ReduceAmount(0)`→`UsedUp`→Destroy；MoneyPickup0 后续 `bDeleteMe=True` | 包字节实读 + step7 实测（删除原因推断） |
| catinv0(Amount=1) | Save21 链中**无 catinv**（额外 9 项之一，不在存档） | `CatInv.DropFrom` spawn 活体 `CatPawn0`+`AWCatController3` → `ReduceAmount(1)`→`UsedUp`→Destroy；CatPawn0 Health=-35、`bDeleteMe=True`、同址 `CatExplosion0` | 运行时 step7 实测（Cat 不在 Save20/21，属作弊注入项） |

**守恒判定**：本场景死亡掉落**不守恒**——21 项库存全部销毁/清空；唯一掉落的 MoneyPickup0 与 Cat 掉落物最终全部 `bDeleteMe=True`；稳定新增可拾取物 = 0。武器因 `P2Weapon.DropFrom` Health<=0 守卫无 spawn（GUR-026/087 相关，见 §9）。

### 6.4 Save21 多 5 个旧库存 export 的解释

Save21 export 表中存在 5 个"旧库存 export"——对象名与 Save20 Inventory 链中活跃成员相同，但在 Save21 中不再位于当前 Inventory 链上，而是作为未被引用的孤儿实例保留在 export 表中：

| Save21 export | 对象 | 类 | serial_offset | serial_size | 对应 Save20 export（在 Save20 Inventory 链中） |
|---|---|---|---|---|---|
| 2112 | `HandsWeapon147` | `Inventory.HandsWeapon` | 3827999 | 98 | exp 2332（链中，Save20 当前手持武器） |
| 2113 | `HandsAmmoInv147` | `Inventory.HandsAmmoInv` | 3828097 | 76 | exp 1591（链中） |
| 2114 | `UrethraAmmoInv147` | `Inventory.UrethraAmmoInv` | 3828173 | 76 | exp 2334（链中） |
| 2123 | `CellPhoneAmmoInv114` | `Inventory.CellPhoneAmmoInv` | 3828992 | 76 | exp 2331（链中） |
| 3169 | `CellPhoneWeapon114` | `Inventory.CellPhoneWeapon` | 4012020 | 85 | exp 3256（链中） |

**来源**：UE2 存档在保存时不会自动清理不再被引用的对象实例。当玩家从 `HandsWeapon147` 切换到 `HandsWeapon194`、`CellPhoneWeapon114` 切换到 `CellPhoneWeapon154` 等时，旧对象实例仍保留在 export 表中，只是不再被 `AWPostalDude.Inventory` 链引用。Save20 的链头是 `MoneyInv22`，链中使用上述 5 个对象；Save21 的链头是 `MatchesAmmoInv2`，链中使用新的同类对象（`HandsWeapon194`、`HandsAmmoInv194`、`UrethraAmmoInv194`、`CellPhoneAmmoInv154`、`CellPhoneWeapon154`），旧的 5 个实例变为孤儿 export。

**为何 Save20 无**：Save20 是较早时刻的 QuickSave，其 Inventory 链仍直接引用这 5 个对象（`HandsWeapon147` 等为链中活跃成员），因此它们不是"旧"实例，而是当前活跃库存。Save21 是较晚时刻的 autosave，库存已更新，旧实例被保留为孤儿 export。

---

## 7. 关键辅助对象解读（AWDudePlayer / AWPostalDude）

### 7.1 AWDudePlayer
- Save20 `AWDudePlayer1` (exp 867)：`MyPawn/Pawn/ViewTarget=AWPostalDude1`、`PawnClass/PreviousPawnClass=GameTypes.AWPostalDude` (import -1544)、`LastWeaponOffset=2`、`LastWeaponOffsetHands=2`、`MyOldState=PlayerWalking`、`bDidPrepForSave=true`、`Player=None`、`LastPawnWeapon=Inventory.HandsWeapon` (import -31)
- Save21 `AWDudePlayer2` (exp 855)：`MyPawn/Pawn/ViewTarget=AWPostalDude2`、`PawnClass/PreviousPawnClass=GameTypes.AWPostalDude` (import -1546)、`LastWeaponOffsetHands=2`、`Player=None`，**无** `LastWeaponOffset`/`MyOldState`/`bDidPrepForSave`/`LastPawnWeapon`

### 7.2 AWPostalDude
- Save20 `AWPostalDude1` (exp 361)：`Inventory=MoneyInv22`、`Weapon=HandsWeapon147`、`SelectedItem=MapInv0`、`Health=300`、`bPlayer=true`、`Controller/Owner=AWDudePlayer1`、`Instigator=self`、`MyFoot=FootWeapon1`、`MyUrethra=UrethraWeapon1`、`myHead=AWDudeHead1`、`LeftHandBird=HandsWeaponLeft1`、`bGotDefaultInventory=true`
- Save21 `AWPostalDude2` (exp 360)：`Inventory=MatchesAmmoInv2`、`Weapon=HandsWeapon194`、`SelectedItem=MapInv1`、`Health=300`、`bPlayer=true`、`Controller/Owner=AWDudePlayer2`、`Instigator=self`、`MyFoot=FootWeapon2`、`MyUrethra=UrethraWeapon2`、`myHead=AWDudeHead2`、`LeftHandBird=HandsWeaponLeft2`、`bGotDefaultInventory=true`、`AnimGroupUsed=1`、`NetPriority=3.0`

`AWDudePlayer.CurrentClothes` 未在 tag 流出现（GUR-006 保留）。`AWGameState.CurrentClothes` 为类引用 `Inventory.DudeClothesInv`（非实例），由 `GameState.PostTravel` §1677 恢复到 `p2p.CurrentClothes` 并 `SetClothes`（`P2Player.uc:4266` 注释：“CurrentClothes is saved by the gamestate”）。

---

## 8. GUR 逐项更新与仍黑盒项

**声明**：GUR 权威登记表 `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` **未修改**。本节仅给出本步证据更新与建议口径；权威登记 `current_status`/`disposition` 保持原值。

| GUR | 权威原状态 | 本步证据更新 | 建议口径 | 仍黑盒 |
|---|---|---|---|---|
| GUR-001 | OPEN/F2/STATIC_SOURCE/NO/PRESERVED | 两存档 `AWGameState`/`AWDudePlayer`/`AWPostalDude`/Inventory 全属性已逐字节实读；`.usa` 实际字段写入**已证**（核心字段） | 静态路径已给，`.usa` 核心字段实读已闭 | 全类 Per-property 实际写入字节仍黑盒（本步仅覆盖 GameState/player/inventory 核心字段，见 §9 第 4 项） |
| GUR-003 | OPEN/F4/STATIC_SOURCE/NO/PRESERVED | 存档内对象引用全部按 compact index 重建（Export/Import 双向），`AWGameState.Instigator→AWPostalDude`、`Inventory 链→AWPostalDude` 均可循环验证 | 对象引用在同包内按索引重建已证 | 跨包/跨读档后对象指针是否 `==` 同一身份（GUR-061 相关） |
| GUR-006 | OPEN/F2/STATIC_SOURCE/NO/PRESERVED | `P2Player.CurrentClothes` 未在 `AWDudePlayer` tag 流出现；`GameState.CurrentClothes` 以类引用落盘，由 PostTravel 恢复 | “无直接序列化语句”结论得到 `.usa` 实读佐证 | CurrentClothes 实例在 P2Player 侧如何重建仍未定位专门语句 |
| GUR-007 | OPEN/F3/DATA_COVERAGE/NO/PRESERVED | 12 项 Inventory 逐类/逐属性实读，类集合与 `Inventory` 183 类中的常用默认类一致 | 默认库存类序列化已证 | 全部 183 inventory 类逐类序列化覆盖仍 DATA_COVERAGE |
| GUR-009 | OPEN/F2/STATIC_SOURCE/NO/PRESERVED | `KParams`/`KParamsTrans` 字符串在两存档 names 表与 tag 流中 **0 次出现**（全文件字节搜索 `KParams`=1 处仅为非属性上下文、`KParamsTrans`=0）；`P2Pawn.PreSaveGame` `KParamsTrans=KParams; KParams=None` 脚本交换已实锤（file:line） | PreSaveGame 属性交换脚本端已闭 | 原生侧是否据此排除 KParams 序列化仍未验证（需 C5 存档运行时） |
| GUR-026 | `0_OF_30_PROVEN`/F4/SEMANTIC/NO/PRESERVED | step7 实测：Pawn 死亡端 `exec_destroy(uf=DiscardInventory)`×19、`UsedUp`×3、`Destroy`/`Destroyed`、`DestroyAllInventory` 相关清空命中；附件销毁命中 | 死亡端销毁链有实机证据，可细化为“部分进展” | 30 条原生销毁声明逐条完整证明仍未闭（保留） |
| GUR-046 | OPEN_BLOCKED_BY_NATIVE/F4/SEMANTIC/NO/PRESERVED | 同包内对象引用按索引重建已验证（§6.2），但跨读档新 `PackageN` 实例（step6 实测）说明身份不跨包保留 | 同包身份已证，跨包身份未证 | 超越存储 key 的对象身份是否保留（运行时） |
| GUR-047 | HANDED_OFF_TO_WP01/F6/HANDOFF/NO/PRESERVED | 本步 `.usa` 实读给出 GameState/player/inventory 完整保存契约的实际字节（GameStateVariables 省略、CurrentClothes 类引用、Inventory 12 项链） | 可作为 WP01 serializer 工作的实锤输入，建议从 handoff 转为“待 WP01 确认” | 完整保存契约是否覆盖所有边界情况仍由 WP01 判定 |
| GUR-061 | OPEN_BLOCKED_BY_NATIVE/F2/DECOMPILER/NO/PRESERVED | **命名差异需注明**：权威行 issue 为 `UPendingLevel` 构造/填充与 inventory 原生转移；第 6 步报告将其标为“跨旅行指针同一性（实测不保持）”。本步 `.usa` 解析不涉及 UPendingLevel；step6 实测已证旅行前后 `AWGameState`/`AWPostalDude` 指针**不保持**（新实例、旧对象含 `RF_Destroyed`） | 两段口径并列：权威行聚焦 UPendingLevel/native transfer（仍未证）；第 6 步聚焦指针同一性（实测不保持）；**避免混淆** | UPendingLevel 构造/填充、原生 inventory 转移（需 native 运行时，C5/C6 边界） |
| GUR-067 | OPEN_BLOCKED_BY_NATIVE/F4/SEMANTIC/NO/PRESERVED | 同 GUR-046：同包身份已证，跨包/跨读档新实例说明不跨包保留 | 同上 | 运行时身份守恒未证 |
| GUR-087 | PARTIAL/F4/SEMANTIC/NO/PRESERVED | step7 实测得到**不守恒反例**：21 项库存全销毁；MoneyPickup0/CatPawn0/PickupHitPuff 均最终 `bDeleteMe=True`；稳定新增 Pickup=0 | 死亡掉落场景级不守恒证据 | 全子系统级守恒仍未验证（保留 PARTIAL） |

### 8.1 GUR-061 口径并列说明（避免混淆）
- **权威登记（未修改）**：`GUR-061` issue = “`UPendingLevel` 构造/填充，以及 inventory 原生转移”，`current_status=OPEN_BLOCKED_BY_NATIVE`，`blocking_scope=DECOMPILER`，`runtime_required=NO`。
- **第 6 步报告口径**：GUR-061 被标为“跨旅行对象指针同一性”，实测结论“指针不保持”（`Startup.AWGameState0` 0x2304e290 → 到达后 `suburbs-3.AWGameState1` 0x4ed5b900，新实例；旧对象 flags 含 `RF_Destroyed`）。
- **本步立场**：两段口径**并列、不等价**。本步 `.usa` 静态解析不触及 UPendingLevel；step6 实测仅证指针不保持，不证 UPendingLevel 构造/填充细节。报告中不将“指针不保持”等同于“UPendingLevel 未构造/填充”。

---

## 9. 仍黑盒项清单（本步不覆盖）

1. `UPendingLevel` 构造/填充与 inventory 原生转移（GUR-061 权威行 issue，需 native 运行时/C5 边界）。
2. 跨包/跨读档对象指针同一性 `==`（GUR-003/046/067，step6 已证新实例，未证指针相等）。
3. 全 183 inventory 类逐类序列化覆盖（GUR-007，DATA_COVERAGE）。
4. Per-property `.usa` 实际写入字节的全类覆盖（GUR-001，本步仅覆盖 GameState/player/inventory 核心字段）。
5. KParams PreSaveGame 交换的原生排他语义（GUR-009，需 C5 存档运行时）。
6. 死亡掉落全子系统级守恒（GUR-087，本步仅场景级不守恒）。
7. `CurrentClothes` 在 `P2Player` 侧的实例重建（GUR-006）。

---

## 9.1 `.u` 包格式对照（`.usa` 与 `.u` 包头/表结构异同）

`.usa` 存档包与 `.u` 资源/代码包（如 `Postal2Game.u`）均使用 UE2 `FPackageFileSummary` 包头，表结构相同（names/imports/exports 三区），但在内容口径与用途上有显著差异：

| 对比项 | `.usa` 存档包（Save20/Save21） | `.u` 包（如 `Postal2Game.u`） |
|---|---|---|
| 用途 | 运行时存档，包含关卡对象实例及其序列化属性 | 资源/代码包，包含类定义、默认属性、静态资源 |
| 版本 | 118/2 | 118/2 |
| PackageFlags | 0x1 | 0x1 |
| NameCount | 19842 / 19822 | 8732（Postal2Game.u） |
| NameOffset | 64 | 64 |
| ExportCount | 12011 / 12010 | 15602（Postal2Game.u） |
| ExportOffset | 16097664 / 15999407 | 3654715（Postal2Game.u） |
| ImportCount | 6173 / 6178 | 1721（Postal2Game.u） |
| ImportOffset | 16036122 / 15937815 | 3637550（Postal2Game.u） |
| GUID | 各存档唯一（`44FA50…` / `4D8A17…`） | 包固定（`D69125FC…`） |
| Names 表内容 | 运行时对象名称（如 `AWPostalDude1`、`MoneyInv22`） | 类/资源名称（如 `P2Pawn`、`Engine.Texture`） |
| Exports 表内容 | 对象实例（带 `serial_offset`/`serial_size` 序列化数据） | 类/默认对象（`serial_size` 为默认属性块大小） |
| Imports 表内容 | 跨包引用（如 `Inventory.DudeClothesInv` 类引用） | 包间依赖（如 `Core.Package`、`Engine.Class`） |
| 序列化数据区 | 存在，包含每个对象的属性 tag 流 | 存在，但为类默认属性块 |
| export 表与文件尾对齐 | 是（size 汇总严格对齐） | 是 |

**异同总结**：
- **相同**：包头字段语义、表结构（names/imports/exports）、compact index 编码、UE1 风格属性标签格式、Generations=1、NetObjectCount=0。
- **不同**：`.usa` 是单关卡运行时快照，names/exports 数量更大（包含大量运行时实例名）；`.u` 是编译后的代码/资源包，exports 主要是类定义，imports 较少（包间依赖相对固定）。
- **共性**：两者均无 gap/overlap，export 表 size 汇总与文件尾严格对齐，可基于 UELib 1.12.0 统一解析。

---

## 10. CSV 自检与交付核对

### 10.1 自检脚本（运行前）

```bash
python3 - <<'PY'
import csv, io, os
files=['code/usa_package_structure.csv','code/usa_object_table.csv','code/usa_gamestate_properties.csv',
       'code/usa_names_full.csv','code/usa_exports_full.csv','code/usa_imports_full.csv']
for path in files:
    raw=open(path,'rb').read()
    assert not raw.startswith(b'\xef\xbb\xbf'), path+' has BOM'
    text=raw.decode('utf-8')
    rows=list(csv.reader(text.splitlines()))
    header=rows[0]; ncol=len(header)
    bad=[(i+1,len(r)) for i,r in enumerate(rows[1:],1) if len(r)!=ncol]
    assert not bad, path+' col mismatch: '+str(bad[:5])
    # 逗号字段引号检查：对原始文本行按 CSV 规则切分，每个字段若含逗号必须被双引号包围。
    # 注：此处对原始字节层面字段检查（非 csv.reader 解析后已去引号的字段），避免空转。
    # 统计 comma_fields 为含逗号字段数（均已正确双引号包围，非违规）。
    comma_fields=0
    for lineno,line in enumerate(text.splitlines(),1):
        fields=[]; cur=''; in_q=False
        for ch in line:
            if ch=='"': in_q=not in_q; cur+=ch
            elif ch==',' and not in_q:
                fields.append(cur); cur=''
            else: cur+=ch
        fields.append(cur)
        for f in fields:
            inner=f[1:-1] if (f.startswith('"') and f.endswith('"')) else f
            if ',' in inner:
                comma_fields+=1
                assert f.startswith('"') and f.endswith('"'), f'{path}:{lineno} unquoted comma field: {f[:70]}'
    # 数据层往返完整性
    out=io.StringIO(newline=''); w=csv.writer(out, lineterminator='\n'); w.writerows(rows)
    rows2=list(csv.reader(out.getvalue().splitlines()))
    assert rows2==rows, path+' data round-trip mismatch'
    print(path,'OK data_rows=',len(rows)-1,'cols=',ncol,'comma_fields=',comma_fields)
print('ALL CSV SELF-CHECKS PASS')
PY
```

### 10.2 自检结果（已运行，脚本见 §10.1）
```
code/usa_package_structure.csv OK data_rows=2 cols=34 comma_fields=0 (OK)
code/usa_object_table.csv OK data_rows=49 cols=12 comma_fields=0 (OK)
code/usa_gamestate_properties.csv OK data_rows=45 cols=18 comma_fields=9 (OK)
code/usa_names_full.csv OK data_rows=39664 cols=6 comma_fields=238 (OK)
code/usa_exports_full.csv OK data_rows=24021 cols=15 comma_fields=0 (OK)
code/usa_imports_full.csv OK data_rows=12351 cols=8 comma_fields=0 (OK)
ALL CSV SELF-CHECKS PASS
```
- `comma_fields` 为含逗号字段数，均已正确双引号包围（非违规）；0 违规。
- `code/usa_package_structure.csv`：2 数据行 / 34 列，无 BOM，字段数=表头。
- `code/usa_object_table.csv`：49 数据行 / 12 列，无 BOM，字段数=表头。
- `code/usa_gamestate_properties.csv`：45 数据行 / 18 列，无 BOM，字段数=表头（含逗号字段如 `raw=...`、值描述已加双引号）。
- `code/usa_names_full.csv`、`code/usa_exports_full.csv`、`code/usa_imports_full.csv`：逐项包表，行数与包头计数严格对账（Names 19842/19822、Imports 6173/6178、Exports 12011/12010）。
- 计数对账：export 表 size 汇总 225446/225406 与文件尾对齐；names/serial/export 三区无 gap/overlap；两存档 Inventory 链各 12 项，AWGameState None 终止符 @178/@208 与 serial_size 179/209 一致。

### 10.3 提交核对（执行时）
`git status --short` 预期仅新增：
- `code/CODE_USA_PARSE_REPORT.md`
- `code/usa_package_structure.csv`
- `code/usa_object_table.csv`
- `code/usa_gamestate_properties.csv`
- `code/usa_names_full.csv`
- `code/usa_exports_full.csv`
- `code/usa_imports_full.csv`
**不得**纳入 `runtime/` 下未跟踪的 step7 证据。

---

## 11. 最终交付说明

- 报告：`code/CODE_USA_PARSE_REPORT.md`（本文件）
- CSV：`code/usa_package_structure.csv`、`code/usa_object_table.csv`、`code/usa_gamestate_properties.csv`、`code/usa_names_full.csv`、`code/usa_exports_full.csv`、`code/usa_imports_full.csv`
- 分支：`rebuild/stp-ucc-trial`，基线 HEAD `1672706a`
- 提交：改报告 1 文件 + 新增逐项 CSV 3 文件（`usa_names_full.csv`、`usa_exports_full.csv`、`usa_imports_full.csv`）；`runtime/` step7 证据保持未跟踪，不提交；GUR 权威登记表不改。

---

## 附录：已封存前 3 步产出（不得改动）

- `code/CODE_DEATH_DROP_REPORT.md`、`code/CODE_GAMESTATE_TRAVEL_REPORT.md`、`code/CODE_PL_PACKAGES_REPORT.md`
- `code/death_chain_script_callsites.csv`、`code/dropfrom_spawn_callsites.csv`、`code/gamestate_travel_serialization_callsites.csv`、`code/native_dispatch_callsites.csv`、`code/native_fname_table.csv`
- `code/pl_package_inventory.csv`、`code/pl_class_inventory.csv`
- `code/pl/skeletons/`（726 个 skeleton .uc）

---

**提交信息（建议）**：`Code step 4: static parse Save20/Save21 .usa UE2 package, export/import tables, GameState + Inventory chain, GUR update (no runtime, .usa read-only on copies)`

**推送**：`git push origin rebuild/stp-ucc-trial`
