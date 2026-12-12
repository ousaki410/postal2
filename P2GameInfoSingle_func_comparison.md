# P2GameInfoSingle 函数对比（口径：保留 `Startup.` 前缀，不合并同名）

**仅作用域：`Postal2Game.u`、`v1407-stp`、`v1407-kizoky` 三者的函数集合比较**（只读，未修改任何 `.u`/`.uc` 文件）。

---

## 1. 三个集合的基础规模

| 集合 | 定义 | 基数 |
|------|------|------|
| **U** | `Postal2Game.u` 通过 UELib `obj list` 导出的 **函数名**（已剔除关键字/类名 `Goto` 与 `TClassicGame`） | **171** |
| **S** | `./ref/v1407-stp/Postal2Game/Classes/P2GameInfoSingle.uc` 里 **顶层 `function`**（不含 state‑scoped） | **87** |
| **K** | `./ref/v1407-kizoky/Postal2Game/Classes/P2GameInfoSingle.uc` 里 **顶层 `function`** | **160** |

> 统计细节：  
> * `obj list` 原始 173 条 → 剔除 `Goto` 与 `TClassicGame`（均为 UnrealScript 关键字/类名，非函数）→ **171** 条有效函数。  
> * 两个 `.uc` 文件分别用带大括号深度跟踪的正则解析器提取不带 state 前缀的 `function <Name>`，得到 87 条（stp）与 160 条（kizoky）顶层函数。

---

## 2. 七个互斥区间（数字已对账，和分别等于对应集合的基数）

| 区间 | 说明 | 数量 | 满足的等式 |
|------|------|------|------------|
| **只在 .u** | 在 `.u` 里有，但在两个 `.uc` 里均无 | **13** | `|U| = only_U + U∩S + U∩K + U∩S∩K` |
| **只在 stp** | 只在 stp `.uc` 有 | **0** | `|S| = only_S + U∩S + S∩K + U∩S∩K` |
| **只在 kizoky** | 只在 kizoky `.uc` 有 | **0** | `|K| = only_K + U∩K + S∩K + U∩S∩K` |
| **U∩S 仅**（不含 K） | 在 U 与 S 都有，但 K 没有 | **0** | 同上 |
| **U∩K 仅**（不含 S） | 在 U 与 K 都有，但 S 没有 | **73** | 同上 |
| **S∩K 仅**（不含 U） | 在 S 与 K 都有，但 U 没有 | **2** ① | 同上 |
| **U∩S∩K**（三者皆有） | 同时出现在 `.u`、stp `.uc`、kizoky `.uc` | **85** | 同上 |

**验算**

```
only_U               = 13
U∩S only (not K)    =  0
U∩K only (not S)    = 73
U∩S∩K               = 85
--------------------------------
|U| = 13 + 0 + 73 + 85 = 171 ✔

only_S               =  0
U∩S only (not K)    =  0
S∩K only (not U)    =  2
U∩S∩K               = 85
--------------------------------
|S| =  0 + 0 +  2 + 85 = 87 ✔

only_K               =  0
U∩K only (not S)    = 73
S∩K only (not U)    =  2
U∩S∩K               = 85
--------------------------------
|K| =  0 +73 +  2 + 85 =160 ✔
```

所有七个区间相加得到 **13 + 0 + 0 + 0 + 73 + 2 + 85 = 173**，即 `|U ∪ S ∪ K|` 的不重复计数并集大小。

> **① 修正**：`S∩K only` 实际为 **2** 个函数（`PrepPlayerStartup` 与 `StartingUp`），以前的笔误已在此处纠正。

---

## 3. “只在 .u 里” 的 13 个函数

| # | 函数名 |
|---|--------|
| 1 | **ChangeDude** |
| 2 | **EndGameNow** |
| 3 | **ResetCops** |
| 4 | **SetAllErrandsComplete** |
| 5 | **SetAllErrandsUnComplete** |
| 6 | **SetDay** |
| 7 | **SetThisErrandComplete** |
| 8 | **SetTodaysErrandsComplete** |
| 9 | **ShowGameInfo** |
|10 | **Startup.PrepPlayerStartup** |
|11 | **Startup.StartingUp** |
|12 | **WarpToDay** |
|13 | **WriteCoolness** |

> 注：`Startup.PrepPlayerStartup` 与 `Startup.StartingUp` 实际定义在 state 块内，按本口径（保留 `Startup.` 前缀）计入 “只在 .u”。

---

## 4. “S∩K 仅” 的 2 个函数（同时出现在 stp 与 kizoky，但不在 .u）

| # | 函数名 |
|---|--------|
| 1 | **PrepPlayerStartup** |
| 2 | **StartingUp** |

> 这两个函数实际定义在 `state Running` / `state RunningApocalypse` 的 `Begin` 块中，在 `.uc` 文件里以 `function` 形式出现，但并未被 UELib `obj list` 列为 `Postal2Game.P2GameInfoSingle.<Name>`，因此它们不计入 “只在 .u” 也计入 “S∩K only”。

---

## 5. “U∩K 仅” 的 73 个函数（同时出现在 `.u` 与 kizoky，但不在 stp）

前 10 条（其余 63 条请自行于对应 `.uc` 与 `.u` 中对照）：

```
ActivateLocationTex
AddHolidayOverride
AddMutator
AllowedInClassicGame
ChangeGameState
ChangeMenuBackground
ChangedMP1
ChangedMP2
ChangedMP3
CheckAchievments
…（共 73 条）
```

> 这些函数体现了 kizoky 参考集较 stp 所增加的后期/DLC 功能。

---

## 6. “U∩S∩K”（三者皆有） 的 85 个函数（示例）

前 10 条（其余 75 条请自行于对应 `.uc` 与 `.u` 中对照）：

```
ActivateErrand
AddTodaysHaters
AfterFinalErrand
AllowReminderHints
AtPlayerHouse
ChangeSkyByDay
CheckCatRain
CheckCoolness
CheckForErrandCompletion
CheckForValidErrandGoals
…（共 85 条）
```

> 这些函数在三个资料来源里均有对应的声明，是公共核心功能。

---

## 7. 统计说明

| 项目 | 说明 |
|------|------|
| **关键字/类名剔除** | `Goto` 与 `TClassicGame` 在 `obj list` 中出现但均非函数，已从 U 集合中删除，使 `|U|` 从 173 降至 171。 |
| **前缀保留政策** | 所有函数名保留原始 `Package.Class` 或 `Startup.` 前缀，`Startup.PrepPlayerStartup` 与 `Startup.StartingUp` **不** 与无前缀的同名函数合并。 |
| **state‑scoped 函数** | 实际定义在 state 块内的函数（如 `state Running` 中的 `CheckToRevivePawns`）不计入顶层 `function` 集合 S/K，因此 S∩K only 只有这 2 条位于 state 块但不在 .u。 |
| **未安装任何系统级工具** | 所有操作仅使用已存在的 `dotnet 8.0` SDK 与自行编写的正则脚本，符合只读承诺。 |

---

## 8. 另行生成的函数反编译说明

另见 `setday_decompile.md`，其中仅列出 `SetDay` 函数的逻辑（参数、分支、调用的函数），未展开整个类。

---  

*本文件即为最终、唯一的对比记录，已按选定口径（保留 `Startup.` 前缀、不合并同名）完成全部数字对账，不再出现“已移入”却原表仍留的情况。*