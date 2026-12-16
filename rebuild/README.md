# POSTAL 2 完整编译树（重建试点）

**日期：** 2026-12-16  
**编译状态：** **未编译**。本目录只是把 42 个包的源码副本与配置组装好，等待 `ucc` 到位后实测；未运行任何编译/构建流程。lint 数字不是编译结论。

---

## 1. 目录结构

```text
rebuild/
├── README.md                     # 本文件
├── MANIFEST.md                   # 42 包逐包清单与对账
├── ERROR_FIX_REPORT.md           # 第 3 步：Postal2Game 10 条 error 修复报告
├── LINT_ALL_REPORT.md             # 第 4 步：42 包普查与依赖闭包报告
├── ERROR_FIX_ALL_REPORT.md        # 第 5 步：剩余 10 条 error 修复报告
├── lint_kizoky.txt               # 第 2 步：kizoky 底座全量 lint 原始输出
├── lint_decompiled.txt           # 第 2 步：decompiled 体检原始输出
├── lint_rebuild_before.txt       # 第 3 步：Postal2Game 副本修复前 lint
├── lint_rebuild_after.txt        # 第 3 步：Postal2Game 副本修复后 lint
├── lint_all/                     # 第 4 步：42 包逐包 lint 原始输出（每包一份）
├── lint_fix_all/                 # 第 5 步：6 包 before/after lint 原始输出（12 份）
├── lint_tree_before.txt           # 第 7 步：全树联合 lint（补 IpDrv 后、3 条修复前，3 error）
├── lint_tree.txt                 # 第 7 步：全树联合 lint 最终输出（0 error）
├── TREE_LINT_FINDINGS.md          # 第 6 步：全树联合 lint 新增 20 条 error 的定性与清单
├── TREE_FIX_REPORT.md             # 第 7 步：全树 error 收口报告（补 IpDrv + 修 3 条）
├── System/
│   └── Postal2.ini               # 编译配置副本，来源见 §4
├── <包名>/Classes/*.uc           # 42 个包的源码副本，共 2324 个 .uc
│   （7 个为已修副本，35 个为 ref/v1407-kizoky 原样拷贝）
└── Postal2Game/Classes/          # 第 3 步修复副本（本步未改）
```

- **底座：** `ref/v1407-kizoky/`（42 个包目录、2324 个 `.uc`，只读，未修改）。
- **副本来源：** 35 个包从 `ref/v1407-kizoky/<包>/Classes/` 原样拷贝 `.uc`；7 个包在此前的第 3/5 步已修（`rebuild/<包>/Classes/`，本步未改）。
- **非 `.uc` 条目不拷贝：** 各 `Classes/` 中的 `.upkg`、`vssver.scc`、`*.uc.simple`、`*.int` 文件全部留在 `ref/`，未进入 `rebuild/`。逐包清单见 `MANIFEST.md` 与 §5。

---

## 2. 42 个包清单与来源

原样 = 本步从 `ref/v1407-kizoky` 原样拷贝（35 包）；已修 = 此前第 3/5 步修复副本（7 包，本步未改）。

| 包 | `.uc` 数 | 来源 |
|---|---:|---|
| AIPack | 44 | 已修（第 5 步） |
| AWEffects | 53 | 原样 |
| AWGame | 1 | 原样 |
| AWInventory | 31 | 原样 |
| AWPStuff | 71 | 原样 |
| AWPStuffToo | 15 | 原样 |
| AWPawns | 72 | 原样 |
| AWShell | 8 | 原样 |
| AWWrapGame | 1 | 原样 |
| BaseFX | 77 | 原样 |
| BasePeople | 89 | 原样 |
| Core | 7 | 原样 |
| EDStuff | 47 | 已修（第 5 步） |
| Editor | 16 | 原样 |
| Engine | 208 | 已修（第 5 步） |
| FPSGame | 130 | 原样 |
| FX | 193 | 原样 |
| FX2 | 36 | 原样 |
| Fire | 7 | 原样 |
| GameTypes | 57 | 已修（第 5 步） |
| Inventory | 257 | 原样 |
| MoreGame | 66 | 已修（第 5 步） |
| MultiBase | 53 | 原样 |
| MultiGame | 61 | 原样 |
| MultiStuff | 36 | 原样 |
| P2R | 10 | 原样 |
| People | 34 | 原样 |
| Postal2Extras | 16 | 原样 |
| Postal2Game | 136 | 已修（第 3 步） |
| Postal2Holidays | 50 | 原样 |
| PostalArcade | 21 | 原样 |
| ReopeningJune2016Scr | 4 | 原样 |
| Setup | 5 | 原样 |
| Shell | 158 | 原样 |
| UBrowser | 63 | 原样 |
| UDebugMenu | 12 | 原样 |
| UTBrowser | 64 | 原样 |
| UTServerAdmin | 4 | 原样 |
| UWeb | 7 | 原样 |
| UWindow | 81 | 已修（第 5 步） |
| UnrealEd | 7 | 原样 |
| IpDrv | 7 | 原样（STP 1407，第 7 步） |
| WorkshopSample | 16 | 已修（第 7 步） |
| **合计** | **2331** | **36 原样 + 7 已修** |

依赖闭包（第 4 步）：以 Postal2Game 为根 6 包 `Core/Engine/UWindow/FPSGame/BaseFX/Postal2Game`（639 个 `.uc`），均在本树中。

---

## 3. EditPackages 顺序（`rebuild/System/Postal2.ini`）

来源：`game/POSTAL 2/System/Default.ini` 的 `[Editor.EditorEngine]` 段第 308–347 行，原样复制整个文件并保留 40 条 `EditPackages=` 顺序（与第 4 步报告抄录一致）：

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

注意：`game/POSTAL 2/System/Default.ini` 的 `[UnrealEd.UnrealEdEngine]` 段也有 40 条，集合相同、顺序略异（`Postal2Extras` 位置不同）；本配置整体复制原文件，两个段均保留原样。

---

## 4. 将来 `ucc make` 的预期命令与工作目录（**待验证**）

> 以下为规划值，未执行、未验证；`ucc` 到位后须实测确认。

- 预期工作目录：`rebuild/System/`（Unreal Engine 2 的 `ucc` 通常从 `System/` 读取 `Default.ini`/`Postal2.ini` 并查找包源码目录的上级树；具体路径解析待实测）。
- 配置文件名：本树放置为 `Postal2.ini`（第 2 步原始文件名 `Default.ini` 的副本）。UCC 实际读取哪个文件名、是否需要软链/改名为 `Default.ini`、是否需要 `-ini=` 参数，**待实测**。
- 预期命令草案（待验证，不要直接照抄执行）：

```bash
cd rebuild/System
# 草案 A：UCC 读取 System 目录默认 ini
ucc make
# 草案 B：若 UCC 需要显式 ini/路径参数（语法待核实）
ucc make -ini=Postal2.ini
```

- 源码目录结构说明：UCC 编译时按 `EditPackages` 在各包 `Classes/` 下寻找 `.uc`，本树结构为 `rebuild/<包名>/Classes/`（与 UE2 常见 `Package/Classes/` 布局一致）；如 UCC 需要 `System/` 与包目录同级（通常已满足：`rebuild/System/` 与 `rebuild/<包名>/` 同级），待实测确认。

### 4.1 `IpDrv` 源码已补齐（第 7 步）

第 4 步曾查明：kizoky 42 包中无 `IpDrv` 目录；第 7 步已从 `ref/v1407-stp/IpDrv/Classes/` 原样补齐 7 个 `.uc` 到 `rebuild/IpDrv/Classes/`（`diff -rq` 验证一致）。现在 40 条 `EditPackages` 全部有对应源码目录。下面保留当时的两种候选方案作为历史记录（均已无需执行）：

1. **方案 A（先试）：** 保留 `EditPackages=IpDrv`，若 ucc 因找不到 `IpDrv` 包而报错，再按错误信息决定是否处理；
2. **方案 B（备选）：** 若 ucc 明确因缺 `IpDrv` 源码而失败、且确认闭包不依赖它，再考虑注释/移除该行（**本步未执行**；任何改动须另行记录依据）。

---

## 5. 已知风险清单

1. **GameState travel 修饰符改动（第 3 步）：** `rebuild/Postal2Game/Classes/GameState.uc` 的 `struct DynamicGameStateVariable` 四个成员移除了 `travel` 修饰符（usagi 语法解析需要），外层 `var travel array<DynamicGameStateVariable> GameStateVariables;` 保留。潜在运行时/存档行为差异待真实编译与运行验证。
2. **UWindow 出货行为保留（第 5 步）：** `rebuild/UWindow/Classes/UWindowLayoutControl.uc` 的 `PerformLayout()` 在 `for` 循环后仍访问已为 `None` 的 `R.CalcMinHeight()`（v5100 出货行为），仅用 `// usagi: ignore[C021]` 抑制 lint，未改执行语义。若真实编译通过，运行时仍可能 Accessed None，属原版缺陷。
3. **IpDrv 源码来自 STP 1407（第 7 步）：** kizoky 无此目录，已从 `ref/v1407-stp/IpDrv/Classes/` 原样补齐 7 个 `.uc` 到 `rebuild/IpDrv/Classes/`；与 v5100 `IpDrv.u` 可能有版本差异，真实编译/运行行为待 ucc 实测，见 §4.1 与 §5.5。
4. **跨包重名类 6 组（第 4 步）：** ucc 的类解析/优先级可能与 usagi 不同，需编译实测：

| 类名 | 源文件 1 | 源文件 2 |
|---|---|---|
| `Checkpoint` | `GameTypes/Classes/Checkpoint.uc` | `MoreGame/Classes/Checkpoint.uc` |
| `DustersDamage` | `AWPStuff/Classes/DustersDamage.uc` | `AWPStuffToo/Classes/DustersDamage.uc` |
| `MachineGunMuzzleFlash` | `FX2/Classes/MachineGunMuzzleFlash.uc` | `Inventory/Classes/MachinegunMuzzleFlash.uc` |
| `NukeDamage` | `AWPStuff/Classes/NukeDamage.uc` | `AWPStuffToo/Classes/NukeDamage.uc` |
| `NukeTrail` | `AWPStuff/Classes/NukeTrail.uc` | `AWPStuffToo/Classes/NukeTrail.uc` |
| `ShotgunMuzzleFlash` | `FX2/Classes/ShotgunMuzzleFlash.uc` | `Inventory/Classes/ShotgunMuzzleFlash.uc` |

5. **IpDrv 版本风险（第 7 步）：** `rebuild/IpDrv/Classes/` 的 7 个 `.uc` 来自 `ref/v1407-stp/IpDrv/Classes/`（STP 1407 版），与 v5100 的 `IpDrv.u` 可能有差异；本步只为补齐类定义链（`TcpLink`/`UdpLink` 等），未据此认定与 v5100 二进制行为一致。真实编译/运行时行为待 ucc 实测。
6. **未编译口径：** 第 7 步最终全树 lint error=0、warning=7551、project classes=2331、外部继承 0；但 error=0 不等于通过真实编译，未运行 `ucc`/`make`；所有 `usagi ignore` 注释只影响 lint，不影响 UCC。

---

## 6. 非 `.uc` 条目未拷贝清单（按包）

共 21 个包有非 `.uc` 条目，全部未拷入 `rebuild/`；类型包括 `.upkg`、`vssver.scc`、`*.uc.simple`、`WorkshopSample.int`。逐包明细见 `MANIFEST.md`。
