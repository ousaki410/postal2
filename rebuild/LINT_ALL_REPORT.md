# POSTAL 2 重构试点第 4 步 — 全部依赖包 usagi lint 普查报告

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `9c3c7223618663a8f8ed3a5c8021862980ac0c89`（`Resolve usagi error diagnostics for Postal2Game rebuild pilot`）  
**分支：** `rebuild/postal2game-pilot`  
**工具：** DarklightGames/usagi `v0.7.0`（沿用第 2 步已校验的 Linux x86_64 gnu 二进制，未下载新工具）  
**编译状态：** **未编译**。本报告仅汇总 usagi lint 静态普查结果；`error=0` 不等于真实 `ucc`/`make`/`PostED` 编译通过，未运行任何编译/构建流程。

---

## 0. 开工核验

```text
$ git log -1 --format='%H %s'
9c3c7223618663a8f8ed3a5c8021862980ac0c89 Resolve usagi error diagnostics for Postal2Game rebuild pilot

$ git branch --show-current
rebuild/postal2game-pilot
```

- 开工 `HEAD` 实测为 `9c3c722`，符合任务书；已在 `rebuild/postal2game-pilot` 分支工作。
- 底座实测：`ref/v1407-kizoky/` 顶层除 `.git` 外有 **42 个包目录**，全部含 `Classes/` 子目录；`find ref/v1407-kizoky -type f -name '*.uc'` 实测 **2324 个 `.uc`**，与第 1 步盘点数一致。
- 本步只读普查：未改任何 `.uc`，未动 `rebuild/Postal2Game/Classes/` 副本，未改 `ref/`、`game/`、封存证据包或 unresolved register；只在 `rebuild/lint_all/` 写入 42 份原始 lint 输出并生成本报告。

---

## 1. 依赖闭包

### 1.1 `Default.ini` 的 EditPackages 顺序清单（原文）

来源：`game/POSTAL 2/System/Default.ini` 的 `[Editor.EditorEngine]` 段，第 308–347 行，共 40 条，按原文逐行抄录：

```ini
EditPackages=Core
EditPackages=Engine
EditPackages=Fire
EditPackages=Editor
EditPackages=UWindow
EditPackages=UnrealEd
EditPackages=IpDrv
EditPackages=UWeb
EditPackages=FPSGame
EditPackages=BaseFX
EditPackages=Postal2Game
EditPackages=MultiBase
EditPackages=MoreGame
EditPackages=FX
EditPackages=FX2
EditPackages=AWPStuffToo
EditPackages=AWEffects
EditPackages=Inventory
EditPackages=AIPack
EditPackages=BasePeople
EditPackages=People
EditPackages=AWInventory
EditPackages=AWPStuff
EditPackages=Postal2Extras
EditPackages=GameTypes
EditPackages=AWGame
EditPackages=AWPawns
EditPackages=AWWrapGame
EditPackages=MultiStuff
EditPackages=MultiGame
EditPackages=UTServerAdmin
EditPackages=UBrowser
EditPackages=UTBrowser
EditPackages=UDebugMenu
EditPackages=Shell
EditPackages=AWShell
EditPackages=Postal2Holidays
EditPackages=EDStuff
EditPackages=P2R
EditPackages=PostalArcade
```

说明：

- 同一文件 `[UnrealEd.UnrealEdEngine]` 段（第 610–649 行）也列了 40 条 `EditPackages`，集合与上表完全相同，仅顺序有差异（`Postal2Extras` 在该段排在 `AWShell` 之后，而 `GameTypes` 提前到 `AWPStuff` 之后）。
- `game/POSTAL 2/Paradise Lost/System/Default.ini` 是资料片配置，另有 48 条 `EditPackages`（额外含 `PLBase`、`PLFX`、`PLInventory`、`PLPawns`、`PLGame`、`PLShell`、`RevSkr01`、`RevSkr02`；这 8 个包名不在 kizoky 的 42 个包目录中）。本报告按主游戏配置 `game/POSTAL 2/System/Default.ini` 统计。

### 1.2 EditPackages 与 kizoky 包目录对照

| 项目 | 实测 |
|---|---|
| EditPackages 条数（主配置） | 40（无重复） |
| EditPackages 中在 kizoky 无目录者 | `IpDrv`（1 个） |
| kizoky 有目录但不在 EditPackages 者 | `ReopeningJune2016Scr`、`Setup`、`WorkshopSample`（3 个） |
| 两者交集包数 | 39 |

### 1.3 Postal2Game 的项目外父类（83 类，按父类所在包计数）

以 `ref/v1407-kizoky/Postal2Game/Classes/` 全部 136 个类为样本解析 `class ... extends ...`：53 个类的父类仍在 `Postal2Game` 内部，**83 个类的父类在项目外**，无无法解析的父类，也无重名歧义。83 个外部父类分布在 4 个包：

| 父类所在包 | 外部父类类数 | 父类源文件及出现次数（同步细分；逐类名单见附录 A） |
|---|---:|---|
| Engine | 35 | `Info.uc`×7、`Keypoint.uc`×7、`Actor.uc`×4、`PhysicsVolume.uc`×3、`Ammo.uc`×1、`Ammunition.uc`×1、`Interaction.uc`×1、`InventoryAttachment.uc`×1、`Mutator.uc`×1、`NavigationPoint.uc`×1、`Pickup.uc`×1、`Powerups.uc`×1、`Projectile.uc`×1、`Projector.uc`×1、`Teleporter.uc`×1、`Weapon.uc`×1、`WeaponAttachment.uc`×1、`WeaponPickup.uc`×1 |
| FPSGame | 27 | `TravelInv.uc`×8、`Prop.uc`×3、`ScriptedAction.uc`×3、`FPSPawn.uc`×2、`TriggerSuper.uc`×2、`FPSController.uc`×1、`FPSDialog.uc`×1、`FPSGameInfo.uc`×1、`FPSGameState.uc`×1、`FPSHUD.uc`×1、`FPSPlayer.uc`×1、`FPSRootWindow.uc`×1、`FPSScriptedSequence.uc`×1、`SplitMover.uc`×1 |
| BaseFX | 17 | `P2Emitter.uc`×7、`SplatMaker.uc`×3、`EffectMaker.uc`×2、`Splat.uc`×2、`Explosion.uc`×1、`FireEmitter.uc`×1、`TimedEmitter.uc`×1 |
| Core | 4 | `Object.uc`×4 |

#### 1.3.1 直接依赖包（按 extends 关系）

`Postal2Game` 直接依赖的包为：**`Engine`（35 类）、`FPSGame`（27 类）、`BaseFX`（17 类）、`Core`（4 类）**，合计 83 类，正好等于 `Postal2Game` 的外部父类类数。

### 1.4 传递依赖闭包（以 Postal2Game 为根）

对上述外部父类继续沿 `extends` 关系向父包递归，得到 **依赖闭包共 6 个包（639 个 `.uc`）**：

```text
BaseFX
Core
Engine
FPSGame
Postal2Game
UWindow
```

包间依赖边（仅列跨包 extends 边，括号内为类数）：

| 子包 | 跨包 extends 边 |
|---|---|
| `Postal2Game` | `Postal2Game → Engine`（35）、`→ FPSGame`（27）、`→ BaseFX`（17）、`→ Core`（4） |
| `BaseFX` | `BaseFX → Engine`（9） |
| `FPSGame` | `FPSGame → Engine`（45）、`→ Core`（3）、`→ UWindow`（1） |
| `UWindow` | `UWindow → Engine`（3） |
| `Engine` | `Engine → Core`（22） |
| `Core` | 无外部父类（根为 `Core` 的 `Object`） |

- 闭包内父类解析：无缺失父类；`UWindow` 是由 `FPSGame` 的 `FPSRootWindow` 继承 `UWindowRootWindow` 引入的间接依赖。
- 闭包内无重名歧义边（kizoky 全局有 6 组跨包重名类，如 `GameTypes/Checkpoint.uc` 与 `MoreGame/Checkpoint.uc`，但都不在闭包继承链上，且继承解析优先同包）。

#### 1.4.1 两份清单与差集

- **① EditPackages 全量（40 个）**：见 1.1 的原文清单（`Core, Engine, Fire, Editor, UWindow, UnrealEd, IpDrv, UWeb, FPSGame, BaseFX, Postal2Game, MultiBase, MoreGame, FX, FX2, AWPStuffToo, AWEffects, Inventory, AIPack, BasePeople, People, AWInventory, AWPStuff, Postal2Extras, GameTypes, AWGame, AWPawns, AWWrapGame, MultiStuff, MultiGame, UTServerAdmin, UBrowser, UTBrowser, UDebugMenu, Shell, AWShell, Postal2Holidays, EDStuff, P2R, PostalArcade`）。
- **② Postal2Game 依赖闭包（6 个）**：`Core, Engine, UWindow, FPSGame, BaseFX, Postal2Game`。
- **差集**：
  - `EditPackages 全量 − 依赖闭包` = **34 个**：`Fire, Editor, UnrealEd, IpDrv, UWeb, MultiBase, MoreGame, FX, FX2, AWPStuffToo, AWEffects, Inventory, AIPack, BasePeople, People, AWInventory, AWPStuff, Postal2Extras, GameTypes, AWGame, AWPawns, AWWrapGame, MultiStuff, MultiGame, UTServerAdmin, UBrowser, UTBrowser, UDebugMenu, Shell, AWShell, Postal2Holidays, EDStuff, P2R, PostalArcade`。
  - `依赖闭包 − EditPackages 全量` = **空集**（闭包 6 包全在主配置 EditPackages 中）。
  - 另外，kizoky 的 42 个包目录中有 36 个不在闭包内（其中 `ReopeningJune2016Scr`、`Setup`、`WorkshopSample` 也不在主配置 EditPackages 中）；EditPackages 中的 `IpDrv` 在 kizoky 无对应目录。

---

## 2. 逐包 lint 结果

### 2.1 运行方式与原始输出

对 `ref/v1407-kizoky/` 下 42 个包目录逐个执行（与第 2 步相同的 usagi v0.7.0 二进制；每个包独立 lint，不互相加载包）：

```bash
USAGI=/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi
for pkg in <42 个包名>; do
  "$USAGI" lint --no-config --color never --statistics \
    "ref/v1407-kizoky/$pkg/Classes" \
    > "rebuild/lint_all/$pkg.txt" 2>&1
done
```

- 原始输出目录：`rebuild/lint_all/`，实测 42 个 `.txt`，每包一份。
- **口径说明：** 本步按任务书以 `ref/v1407-kizoky` 为统一底座，因此 `rebuild/lint_all/Postal2Game.txt` 是 kizoky 原始基线（10 error / 1527 warning），与第 2 步基线一致；第 3 步已修复的 `rebuild/Postal2Game/Classes`（0 error / 1798 warning）是本步之外的另一份副本，本步未改动它。后文结论同时给出“kizoky 全量口径”与“代入已修 Postal2Game 副本口径”两种汇总。

### 2.2 42 包汇总表

★ 标记为 `Postal2Game` 依赖闭包内包（共 6 个）。error 类型拆分覆盖全部 error 级诊断（`syntax` / `C0xx`）；`—` 表示 0 条。

| 包名 | `.uc` 数 | error | warning | 零诊断文件数 | project classes | error 按类型拆分 |
|---|---:|---:|---:|---:|---:|---|
| AIPack | 44 | 1 | 305 | 8 | 43 | syntax×1 |
| AWEffects | 53 | 0 | 9 | 49 | 53 | — |
| AWGame | 1 | 0 | 0 | 1 | 1 | — |
| AWInventory | 31 | 0 | 188 | 13 | 31 | — |
| AWPStuff | 71 | 0 | 102 | 49 | 71 | — |
| AWPStuffToo | 15 | 0 | 1 | 14 | 15 | — |
| AWPawns | 72 | 0 | 302 | 48 | 72 | — |
| AWShell | 8 | 0 | 15 | 4 | 8 | — |
| AWWrapGame | 1 | 0 | 1 | 0 | 1 | — |
| BaseFX ★ | 77 | 0 | 50 | 64 | 77 | — |
| BasePeople | 89 | 0 | 565 | 44 | 89 | — |
| Core ★ | 7 | 0 | 23 | 3 | 7 | — |
| EDStuff | 47 | 1 | 86 | 29 | 47 | C003×1 |
| Editor | 16 | 0 | 69 | 3 | 16 | — |
| Engine ★ | 208 | 1 | 747 | 103 | 208 | C001×1 |
| FPSGame ★ | 130 | 0 | 260 | 89 | 130 | — |
| FX | 193 | 0 | 299 | 140 | 193 | — |
| FX2 | 36 | 0 | 13 | 26 | 36 | — |
| Fire | 7 | 0 | 12 | 0 | 7 | — |
| GameTypes | 57 | 4 | 233 | 27 | 54 | C002×1; syntax×3 |
| Inventory | 257 | 0 | 449 | 177 | 257 | — |
| MoreGame | 66 | 2 | 61 | 36 | 64 | syntax×2 |
| MultiBase | 53 | 0 | 268 | 15 | 53 | — |
| MultiGame | 61 | 0 | 70 | 45 | 61 | — |
| MultiStuff | 36 | 0 | 27 | 31 | 36 | — |
| P2R | 10 | 0 | 8 | 5 | 10 | — |
| People | 34 | 0 | 188 | 24 | 34 | — |
| Postal2Extras | 16 | 0 | 72 | 3 | 16 | — |
| Postal2Game ★ | 136 | 10 | 1527 | 60 | 130 | C003×1; C023×1; C025×2; syntax×6 |
| Postal2Holidays | 50 | 0 | 126 | 33 | 50 | — |
| PostalArcade | 21 | 0 | 8 | 14 | 21 | — |
| ReopeningJune2016Scr | 4 | 0 | 5 | 0 | 4 | — |
| Setup | 5 | 0 | 3 | 3 | 5 | — |
| Shell | 158 | 0 | 687 | 71 | 158 | — |
| UBrowser | 63 | 0 | 75 | 35 | 63 | — |
| UDebugMenu | 12 | 0 | 25 | 6 | 12 | — |
| UTBrowser | 64 | 0 | 80 | 47 | 64 | — |
| UTServerAdmin | 4 | 0 | 39 | 0 | 4 | — |
| UWeb | 7 | 0 | 4 | 6 | 7 | — |
| UWindow ★ | 81 | 1 | 220 | 38 | 81 | C021×1 |
| UnrealEd | 7 | 0 | 7 | 4 | 7 | — |
| WorkshopSample | 16 | 0 | 24 | 12 | 16 | — |
| **合计** | **2324** | **20** | **7253** | **1379** | **2312** | **C001×1; C002×1; C003×2; C021×1; C023×1; C025×2; syntax×12** |

#### 2.2.1 合计与勾稽核对

- 逐包 `.uc` 之和：**2324** = 表内合计（42 包全部纳入）；与 `find` 实测一致。
- 逐包 error 之和：**20** = 表内合计；逐包 warning 之和：**7253** = 表内合计；总诊断数 = 20 + 7253 = **7273**。
- 逐包零诊断文件数之和：**1379** = 表内合计；有至少一条诊断的文件数 = 2324 − 1379 = **945**。
- 逐包 project classes 之和：**2312** = 表内合计；比 `.uc` 总数少 **12**，原因是 4 个包中 12 个 `.uc` 因 `syntax` 错误未完成解析：`AIPack` 少 1（44→43）、`GameTypes` 少 3（57→54）、`MoreGame` 少 2（66→64）、`Postal2Game` 少 6（136→130），1+3+2+6=12，其余包 project classes 均等于本包 `.uc` 数。
- error 按类型合计勾稽：`C001` 1 + `C002` 1 + `C003` 2 + `C021` 1 + `C023` 1 + `C025` 2 + `syntax` 12 = **20**，与逐包 error 之和一致。
- warning 按类型计数之和为 **7253**，与逐包 warning 之和一致（最高为 `N006` 2220、`R009` 1307、`R002` 790、`R018` 621、`D001` 410）。
- `rebuild/lint_all/AWGame.txt` 为唯一无任何诊断的包（1 个类、0 error、0 warning、1 个零诊断文件、project classes 1），其 lint 退出码为 0；其余包即使只有 warning 也返回非零退出码，因此本步不以退出码判定是否有 error。

### 2.3 全部 20 条 error 明细

（路径相对 `ref/v1407-kizoky/`；定位为 usagi 原始行列。）

| 包 | 规则 | 规则名 | 位置 | 原始摘要 |
|---|---|---|---|---|
| AIPack | `syntax` | — | `AIPack/Classes/OperateMePoint.uc:11:24` | expected var_size |
| EDStuff | `C003` | defaultproperties-name-literal | `EDStuff/Classes/GSelectWeapon.uc:386:18` | Values in the defaultproperties block cannot be initialized with name literals; use string literal instead (e.g., "EDWeaponSounds.Pistol.Glock_slidesnap") |
| Engine | `C001` | multiple-function-types | `Engine/Classes/PlayerController.uc:2316:1` | Multiple function types declared |
| GameTypes | `syntax` | — | `GameTypes/Classes/DialogLoader.uc:21:24` | expected var_size |
| GameTypes | `syntax` | — | `GameTypes/Classes/MeshLoader.uc:20:24` | expected var_size |
| GameTypes | `C002` | exec-consecutive-float-arguments | `GameTypes/Classes/P2CheatManager.uc:2190:52` | functions with the exec modifier cannot correctly parse consecutive float arguments when invoked from the console |
| GameTypes | `syntax` | — | `GameTypes/Classes/TextureLoader.uc:20:24` | expected var_size |
| MoreGame | `syntax` | — | `MoreGame/Classes/ACTION_PropAnimated.uc:35:3` | expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new |
| MoreGame | `syntax` | — | `MoreGame/Classes/ChangeViewTrigger.uc:170:2` | expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new |
| Postal2Game | `syntax` | — | `Postal2Game/Classes/ChamelHead.uc:257:4` | expected array_access, member_access, call, monadic_post_verb, or dyadic_verb |
| Postal2Game | `syntax` | — | `Postal2Game/Classes/Chameleon.uc:552:5` | expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new |
| Postal2Game | `syntax` | — | `Postal2Game/Classes/GameState.uc:528:18` | expected var_size |
| Postal2Game | `C003` | defaultproperties-name-literal | `Postal2Game/Classes/LambController.uc:2936:13` | Values in the defaultproperties block cannot be initialized with name literals; use string literal instead (e.g., "Thinking") |
| Postal2Game | `syntax` | — | `Postal2Game/Classes/P2GameInfo.uc:153:8` | expected struct_modifier |
| Postal2Game | `C025` | type-mismatch | `Postal2Game/Classes/P2GameInfoSingle.uc:4912:7` | argument `LevelName` of `Goto` is a `string`, not a `name` |
| Postal2Game | `C025` | type-mismatch | `Postal2Game/Classes/P2GameInfoSingle.uc:4935:7` | argument `LevelName` of `Goto` is a `string`, not a `name` |
| Postal2Game | `syntax` | — | `Postal2Game/Classes/P2Player.uc:257:11` | expected array_type, class_type, enum_declaration, or struct_declaration |
| Postal2Game | `C023` | missing-argument | `Postal2Game/Classes/P2PowerupPickup.uc:797:10` | call of `Trigger` leaves out the argument `EventInstigator` |
| Postal2Game | `syntax` | — | `Postal2Game/Classes/ProtestorInfo.uc:19:25` | expected var_size |
| UWindow | `C021` | known-none-access | `UWindow/Classes/UWindowLayoutControl.uc:56:17` | `R` is `None` here, so using it is an Accessed None |

### 2.4 error 为 0 的包（可直接进编译链候选）

按 kizoky 原始 lint 口径，42 包中有 **35 个包 `error=0`**（★ 为依赖闭包内包）：

`AWEffects`、`AWGame`、`AWInventory`、`AWPStuff`、`AWPStuffToo`、`AWPawns`、`AWShell`、`AWWrapGame`、`BaseFX` ★、`BasePeople`、`Core` ★、`Editor`、`FPSGame` ★、`FX`、`FX2`、`Fire`、`Inventory`、`MultiBase`、`MultiGame`、`MultiStuff`、`P2R`、`People`、`Postal2Extras`、`Postal2Holidays`、`PostalArcade`、`ReopeningJune2016Scr`、`Setup`、`Shell`、`UBrowser`、`UDebugMenu`、`UTBrowser`、`UTServerAdmin`、`UWeb`、`UnrealEd`、`WorkshopSample`

说明：以上仅表示 usagi lint 没有 error 级诊断，不代表真实编译通过，且这些包仍有 warning（见 2.2 表）。依赖闭包内若采用第 3 步已清零的 `rebuild/Postal2Game/Classes`，则闭包内 `error=0` 的候选为 `Core`、`BaseFX`、`FPSGame` 以及已修副本 `Postal2Game`；kizoky 原始 `Postal2Game` 本身仍有 10 条 error（见第 3 节两种口径）。

---

## 3. 结论与修复批次建议（只建议，不执行）

### 3.1 error 总量与分布

#### 3.1.1 全量 42 包（kizoky 原始底座口径）

- 共 **20 条 error / 7253 条 warning**；**35 个包 error=0**，**7 个包有 error**。
- error 最多的三个包：**`Postal2Game` 10 条**（syntax×6、C003×1、C023×1、C025×2）、**`GameTypes` 4 条**（syntax×3、C002×1）、**`MoreGame` 2 条**（syntax×2）；其余 4 个有 error 包各 1 条：`AIPack`（syntax×1）、`EDStuff`（C003×1）、`Engine`（C001×1）、`UWindow`（C021×1）。
- error 类型总计：`syntax` 12、`C003` 2、`C025` 2、`C001` 1、`C002` 1、`C021` 1、`C023` 1。

#### 3.1.2 依赖闭包内（6 包：BaseFX、Core、Engine、FPSGame、Postal2Game、UWindow）

闭包内共 **639 个 `.uc`、2827 条 warning、357 个零诊断文件、633 个 project classes**。按 kizoky 原始口径，闭包内 **error 共 12 条**：

| 包 | `.uc` | error | error 类型 | 说明 |
|---|---:|---:|---|---|
| `Postal2Game` | 136 | 10 | syntax×6、C003×1、C023×1、C025×2 | kizoky 原始基线；第 3 步已在重建副本全部处置为 0 error |
| `Engine` | 208 | 1 | C001×1 | `PlayerController.uc:2316` `event function ProgressCommand` 报 multiple-function-types |
| `UWindow` | 81 | 1 | C021×1 | `UWindowLayoutControl.uc:56` `R` 被报 known-none-access |
| `BaseFX` | 77 | 0 | — | 闭包内 0 error |
| `Core` | 7 | 0 | — | 闭包内 0 error |
| `FPSGame` | 130 | 0 | — | 闭包内 0 error |
| **合计** | **639** | **12** | | **大头是 Postal2Game（10/12，占闭包 error 83.3%）**；去掉已修的 Postal2Game 副本后，闭包剩余 **2 条**（Engine 1、UWindow 1） |

- **若代入第 3 步已修的 `rebuild/Postal2Game/Classes` 副本口径：** 闭包 error = **2 条**（`Engine` C001×1、`UWindow` C021×1），`Postal2Game` 为 **0**；全量 42 包的 error 也会由 20 降为 **10 条**（闭包剩余 2 + 闭包外 8）。
- 闭包外（36 包，1685 个 `.uc`）error = **8 条**，分布在 4 个包：

| 包 | error | 类型 | 位置与摘要 |
|---|---:|---|---|
| `GameTypes` | 4 | syntax×3、C002×1 | `DialogLoader.uc:21`、`MeshLoader.uc:20`、`TextureLoader.uc:20` 均报 `expected var_size`（`var ()globalconfig` 缺空格）；`P2CheatManager.uc:2190` 报 C002（exec 连续 float 参数） |
| `MoreGame` | 2 | syntax×2 | `ACTION_PropAnimated.uc:35`（`switch ActionType` 后 `{` 报错）、`ChangeViewTrigger.uc:170`（`switch NewView` 后 `{` 报错） |
| `AIPack` | 1 | syntax×1 | `OperateMePoint.uc:11` `var()export editinline ...` 报 `expected var_size`（`var()` 与 `export` 缺空格） |
| `EDStuff` | 1 | C003×1 | `GSelectWeapon.uc:386` defaultproperties 用单引号 name 字面量 `SlideSnapSound='EDWeaponSounds.Pistol.Glock_slidesnap'` |
| **合计** | **8** | | 其余 32 个闭包外包全部 `error=0` |

### 3.2 按 error 量估修复批次建议（仅建议，未执行）

> 以下只按本轮普查的 error 类型、位置与源码片段做批次估算；实际修复前仍须逐条按铁律查证 `decompiled_functions/Postal2Game/<类>/`（或对应类）、`ref/v1407-stp/` 同名类、数据库属性表后再决定修改或抑制。

1. **批次 A — 可优先照第 3 步套路做批量语法规范化（闭包外 3 包，共 6 条 syntax error，6 个文件）**
   - `AIPack`（1）：`OperateMePoint.uc:11` `var()export editinline`，与第 3 步 `ProtestorInfo.uc` 的 token 间空白问题同类。
   - `GameTypes`（3）：`DialogLoader.uc:21`、`MeshLoader.uc:20`、`TextureLoader.uc:20` 均为 `var ()globalconfig` 缺空白，预计可作零语义空白规范化；修完这 3 条后该包仍有 1 条 C002 待单独处理。
   - `MoreGame`（2）：两处无括号 `switch` 后紧跟 `{`，与第 3 步 `ChamelHead.uc`/`Chameleon.uc` 的无括号 `switch` 解析局限同类，预计规范化括号即可。
   - 合计 6 条，量小且模式重复，适合作为一批先做“先查证、再最小规范化（并检查同文件隐藏复发点）”，风险相对低；但仍需遵守不破坏合法代码的前提。
2. **批次 B — 必须逐条定性的非语法/特殊规则（4 包，各 1 条，共 4 条）**
   - `EDStuff`（1 条 C003）：`GSelectWeapon.uc:386` 与第 3 步 `LambController.uc` 的真错误同类，倾向是 defaultproperties name 字面量写法错误；须先核对 v5100 默认值/反编译证据再改为双引号字符串字面量（或按证据处理）。
   - `Engine`（1 条 C001）：`PlayerController.uc:2316` `event function ProgressCommand(...)` 被报 multiple-function-types；需对照官方源码/反编译判断是 usagi 语法覆盖局限还是真源码错误，不能仅凭字面批量改。
   - `UWindow`（1 条 C021）：`UWindowLayoutControl.uc:56` 在 `for` 循环外使用 `R.CalcMinHeight()` 且 linter 推断 `R` 可能为 `None`，属语义/行为问题，需逐条核实原始逻辑后决定修复或抑制。
   - `GameTypes`（1 条 C002）：`P2CheatManager.uc:2190` `exec function Animate(name Anim, optional float a, optional float b)` 的连续 float 参数触发 exec 控制台解析限制，需查证原始设计与官方/反编译证据后逐条定性。
   - 这 4 条之外的 `Postal2Game` 非 syntax 4 条（C003/C023/C025×2）已在第 3 步逐条处置；此处不重复建议。
3. **优先级建议（按编译链收口）：**
   - 若以第 3 步已修的 `Postal2Game` 副本为起点，闭包内只剩 `Engine` C001（1 条）与 `UWindow` C021（1 条）需要收口；建议先做批次 B 中这两个闭包包的逐条定性，再启动真实 ucc 编译链验证最划算。
   - 闭包外 8 条可按“批次 A 6 条 syntax（AIPack/GameTypes/MoreGame）+ 批次 B 2 条非语法（EDStuff C003、GameTypes C002）”处理；其中 35 个 0-error 包无需进入本轮修复。
   - 若完全不使用第 3 步副本、按 kizoky 全量口径统计，则总 20 条中 10 条已经由第 3 步在副本中清零，实际尚未处理的量仍为 10 条（闭包内 2 + 闭包外 8）。

### 3.3 编译状态声明

**未编译。** 本报告所有 error/warning/零诊断/project classes 数字均为 usagi v0.7.0 对 `ref/v1407-kizoky` 的静态 lint 结果（`Postal2Game` 副本对比引用第 3 步已有结果）；未运行 `ucc`、`make`、`PostED` 或任何游戏编译/构建流程，`error=0` 不能写成编译通过。

---

## 4. 推送与远端分支验证

本步产出全部提交到 `rebuild/postal2game-pilot` 分支并推送到 `origin`（未推送 `main`，未合并）。首次推送报告提交 `0579ee00925510413dd3e438eaff364748765f6f` 后，实测执行：

```text
$ git ls-remote origin rebuild/postal2game-pilot
0579ee00925510413dd3e438eaff364748765f6f	refs/heads/rebuild/postal2game-pilot
```

输出证明远端存在 `refs/heads/rebuild/postal2game-pilot`，且当时指向已推送的报告提交 `0579ee00925510413dd3e438eaff364748765f6f`。随后将本段实测输出原样补录进报告，形成同一分支上的最终报告提交并再次推送（因此最终远端 SHA 为该分支最新报告提交；分支存在性已由上述 `git ls-remote` 实证）。`main` 未做任何推送或合并。

---

## 附录 A：Postal2Game 的 83 个项目外父类逐类来源清单

以下仅列 `extends` 声明中直接父类在 `Postal2Game` 之外的 83 个类；每个子类源文件均位于 `ref/v1407-kizoky/Postal2Game/Classes/`，父类源文件路径前缀均为 `ref/v1407-kizoky/`（表内写作 `包/Classes/文件名`）。`Postal2Game` 其余 53 个类的直接父类在该包内部，不在此表。

#### Engine（35 类）

| Postal2Game 子类源文件 | extends 父类 | 父类源文件（kizoky） |
|---|---|---|
| `Postal2Game/Classes/AnthraxHack.uc` | `Info` | `Engine/Classes/Info.uc` |
| `Postal2Game/Classes/Chameleon.uc` | `Info` | `Engine/Classes/Info.uc` |
| `Postal2Game/Classes/ChamelHead.uc` | `Info` | `Engine/Classes/Info.uc` |
| `Postal2Game/Classes/DoorBufferPoint.uc` | `Keypoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/FellOutOfMapVolume.uc` | `PhysicsVolume` | `Engine/Classes/PhysicsVolume.uc` |
| `Postal2Game/Classes/HolidaySpawnerBase.uc` | `Info` | `Engine/Classes/Info.uc` |
| `Postal2Game/Classes/InterestPoint.uc` | `Keypoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/InterestVolume.uc` | `PhysicsVolume` | `Engine/Classes/PhysicsVolume.uc` |
| `Postal2Game/Classes/MapPoint.uc` | `KeyPoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/MuzzleFlashAttachment.uc` | `InventoryAttachment` | `Engine/Classes/InventoryAttachment.uc` |
| `Postal2Game/Classes/P2AmmoInv.uc` | `Ammunition` | `Engine/Classes/Ammunition.uc` |
| `Postal2Game/Classes/P2AmmoPickup.uc` | `Ammo` | `Engine/Classes/Ammo.uc` |
| `Postal2Game/Classes/P2GameMod.uc` | `Mutator` | `Engine/Classes/Mutator.uc` |
| `Postal2Game/Classes/P2HintPoint.uc` | `NavigationPoint` | `Engine/Classes/NavigationPoint.uc` |
| `Postal2Game/Classes/P2PowerupInv.uc` | `Powerups` | `Engine/Classes/Powerups.uc` |
| `Postal2Game/Classes/P2PowerupPickup.uc` | `Pickup` | `Engine/Classes/Pickup.uc` |
| `Postal2Game/Classes/P2Projectile.uc` | `Projectile` | `Engine/Classes/Projectile.uc` |
| `Postal2Game/Classes/P2Screen.uc` | `Interaction` | `Engine/Classes/Interaction.uc` |
| `Postal2Game/Classes/P2ShadowProjector.uc` | `Projector` | `Engine/Classes/Projector.uc` |
| `Postal2Game/Classes/P2ShellMaker.uc` | `Actor` | `Engine/Classes/Actor.uc` |
| `Postal2Game/Classes/P2TriggerVolume.uc` | `PhysicsVolume` | `Engine/Classes/PhysicsVolume.uc` |
| `Postal2Game/Classes/P2Weapon.uc` | `Weapon` | `Engine/Classes/Weapon.uc` |
| `Postal2Game/Classes/P2WeaponAttachment.uc` | `WeaponAttachment` | `Engine/Classes/WeaponAttachment.uc` |
| `Postal2Game/Classes/P2WeaponPickup.uc` | `WeaponPickup` | `Engine/Classes/WeaponPickup.uc` |
| `Postal2Game/Classes/PeoplePart.uc` | `Actor` | `Engine/Classes/Actor.uc` |
| `Postal2Game/Classes/ProtestorInfo.uc` | `Info` | `Engine/Classes/Info.uc` |
| `Postal2Game/Classes/QPathPoint.uc` | `KeyPoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/ShortCircuitScanner.uc` | `Actor` | `Engine/Classes/Actor.uc` |
| `Postal2Game/Classes/SitAssist.uc` | `Info` | `Engine/Classes/Info.uc` |
| `Postal2Game/Classes/StandHerePoint.uc` | `KeyPoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/Telemarketer.uc` | `Keypoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/Telepad.uc` | `Teleporter` | `Engine/Classes/Teleporter.uc` |
| `Postal2Game/Classes/TimedMarker.uc` | `Keypoint` | `Engine/Classes/Keypoint.uc` |
| `Postal2Game/Classes/xCatSilencer.uc` | `Actor` | `Engine/Classes/Actor.uc` |
| `Postal2Game/Classes/xPatchManager.uc` | `Info` | `Engine/Classes/Info.uc` |

#### FPSGame（27 类）

| Postal2Game 子类源文件 | extends 父类 | 父类源文件（kizoky） |
|---|---|---|
| `Postal2Game/Classes/ACTION_ShortCircuitScanner.uc` | `ScriptedAction` | `FPSGame/Classes/ScriptedAction.uc` |
| `Postal2Game/Classes/ACTION_ShowSubtitle.uc` | `ScriptedAction` | `FPSGame/Classes/ScriptedAction.uc` |
| `Postal2Game/Classes/AnimalPawn.uc` | `FPSPawn` | `FPSGame/Classes/FPSPawn.uc` |
| `Postal2Game/Classes/ATMTrigger.uc` | `TriggerSuper` | `FPSGame/Classes/TriggerSuper.uc` |
| `Postal2Game/Classes/DayBlocker.uc` | `Prop` | `FPSGame/Classes/Prop.uc` |
| `Postal2Game/Classes/DayTrigger.uc` | `TriggerSuper` | `FPSGame/Classes/TriggerSuper.uc` |
| `Postal2Game/Classes/DoorBoard.uc` | `prop` | `FPSGame/Classes/Prop.uc` |
| `Postal2Game/Classes/DoorMover.uc` | `SplitMover` | `FPSGame/Classes/SplitMover.uc` |
| `Postal2Game/Classes/DoorTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/GameState.uc` | `FPSGameState` | `FPSGame/Classes/FPSGameState.uc` |
| `Postal2Game/Classes/LambController.uc` | `FPSController` | `FPSGame/Classes/FPSController.uc` |
| `Postal2Game/Classes/P2Dialog.uc` | `FPSDialog` | `FPSGame/Classes/FPSDialog.uc` |
| `Postal2Game/Classes/P2GameInfo.uc` | `FPSGameInfo` | `FPSGame/Classes/FPSGameInfo.uc` |
| `Postal2Game/Classes/P2HUD.uc` | `FPSHUD` | `FPSGame/Classes/FPSHUD.uc` |
| `Postal2Game/Classes/P2Pawn.uc` | `FPSPawn` | `FPSGame/Classes/FPSPawn.uc` |
| `Postal2Game/Classes/P2Player.uc` | `FPSPlayer` | `FPSGame/Classes/FPSPlayer.uc` |
| `Postal2Game/Classes/P2RootWindow.uc` | `FPSRootWindow` | `FPSGame/Classes/FPSRootWindow.uc` |
| `Postal2Game/Classes/P2ScriptedAction.uc` | `ScriptedAction` | `FPSGame/Classes/ScriptedAction.uc` |
| `Postal2Game/Classes/P2ScriptedSequence.uc` | `FPSScriptedSequence` | `FPSGame/Classes/FPSScriptedSequence.uc` |
| `Postal2Game/Classes/PawnTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/PickupTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/PowerupTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/PropAnimated.uc` | `Prop` | `FPSGame/Classes/Prop.uc` |
| `Postal2Game/Classes/RobbedInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/TriggerTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/WeaponTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |
| `Postal2Game/Classes/WindowTravelInv.uc` | `TravelInv` | `FPSGame/Classes/TravelInv.uc` |

#### BaseFX（17 类）

| Postal2Game 子类源文件 | extends 父类 | 父类源文件（kizoky） |
|---|---|---|
| `Postal2Game/Classes/BloodDripSplat.uc` | `Splat` | `BaseFX/Classes/Splat.uc` |
| `Postal2Game/Classes/BloodDripSplatMaker.uc` | `SplatMaker` | `BaseFX/Classes/SplatMaker.uc` |
| `Postal2Game/Classes/BloodExplosionSplatMaker.uc` | `SplatMaker` | `BaseFX/Classes/SplatMaker.uc` |
| `Postal2Game/Classes/BloodImpactHeadShot.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |
| `Postal2Game/Classes/BloodImpactMachineGun.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |
| `Postal2Game/Classes/BloodImpactMaker.uc` | `EffectMaker` | `BaseFX/Classes/EffectMaker.uc` |
| `Postal2Game/Classes/BloodImpactMP.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |
| `Postal2Game/Classes/BloodMachineGunSplat.uc` | `Splat` | `BaseFX/Classes/Splat.uc` |
| `Postal2Game/Classes/BloodMachinegunSplatMaker.uc` | `SplatMaker` | `BaseFX/Classes/SplatMaker.uc` |
| `Postal2Game/Classes/BulletTracer.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |
| `Postal2Game/Classes/BulletTracerMaker.uc` | `EffectMaker` | `BaseFX/Classes/EffectMaker.uc` |
| `Postal2Game/Classes/ChemTorsoEmitter.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |
| `Postal2Game/Classes/FireTorsoEmitter.uc` | `FireEmitter` | `BaseFX/Classes/FireEmitter.uc` |
| `Postal2Game/Classes/P2Explosion.uc` | `Explosion` | `BaseFX/Classes/Explosion.uc` |
| `Postal2Game/Classes/PickupHitPuff.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |
| `Postal2Game/Classes/ShockerSteamEmitter.uc` | `TimedEmitter` | `BaseFX/Classes/TimedEmitter.uc` |
| `Postal2Game/Classes/xMuzzleFlashEmitter.uc` | `P2Emitter` | `BaseFX/Classes/P2Emitter.uc` |

#### Core（4 类）

| Postal2Game 子类源文件 | extends 父类 | 父类源文件（kizoky） |
|---|---|---|
| `Postal2Game/Classes/BoltonDef.uc` | `Object` | `Core/Classes/Object.uc` |
| `Postal2Game/Classes/DayBase.uc` | `Object` | `Core/Classes/Object.uc` |
| `Postal2Game/Classes/ErrandBase.uc` | `Object` | `Core/Classes/Object.uc` |
| `Postal2Game/Classes/ErrandGoal.uc` | `Object` | `Core/Classes/Object.uc` |
