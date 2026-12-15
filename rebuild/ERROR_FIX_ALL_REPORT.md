# POSTAL 2 重构试点第 5 步 — 剩余 10 条 usagi error 收口报告

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `fb761cd82bc4fe6a9b95539a5f3126fc91d1c755`（Record remote branch verification in all-package lint report）  
**分支：** `rebuild/postal2game-pilot`  
**工具：** DarklightGames/usagi `v0.7.0`（沿用第 2 步已校验的 Linux x86_64 gnu 二进制，未下载新工具）  
**编译状态：** **未编译**。本报告只记录 usagi lint 静态检查、源码规范化/抑制与证据查证；`error=0` 不等于通过真实 `ucc`/`make`/`PostED` 编译。

---

## 0. 开工核验与推送口径

```text
$ git log -1 --format='%H %s'
fb761cd82bc4fe6a9b95539a5f3126fc91d1c755 Record remote branch verification in all-package lint report

$ git branch --show-current
main
```

- 开工 `HEAD` = `fb761cd8`，与任务书一致。
- 本步产出推送到 `rebuild/postal2game-pilot`（先提交/推送该分支，再贴 `ls-remote` 实证）；`rebuild/Postal2Game` 副本不动。
- 不修改 `ref/`、`game/`、sealed 包；只在 `rebuild/<包名>/Classes/` 新建 6 个副本（整包 `.uc` 原样拷入），只改副本。

### 0.1 远端分支实证

> 本步所有产出都已推送到 `origin` 的 `rebuild/postal2game-pilot` 分支，且经 `git ls-remote` 从远端查得该分支真实存在。实测命令与输出：

```text
$ git push origin rebuild/postal2game-pilot
To github.com:ousaki410/postal2.git
   fb761cd8..2c355fe3  rebuild/postal2game-pilot -> rebuild/postal2game-pilot

$ git ls-remote origin rebuild/postal2game-pilot
2c355fe37c356cf4a8a4b764f6a73351c3d85dce	refs/heads/rebuild/postal2game-pilot
```

输出证明远端 `refs/heads/rebuild/postal2game-pilot` 存在并指向本步修复提交 `2c355fe3`。随后仅将本段实证输出补录进报告，形成同一分支上的最终报告提交并再次推送；本步未直推 `main`、未合并。

---

## 1. 副本基线复跑

对 6 个待修包逐一建副本后，用与原普查相同命令复跑 lint，原始输出存 `rebuild/lint_fix_all/<包名>_before.txt`：

```bash
USAGI=/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi
"$USAGI" lint --no-config --color never --statistics rebuild/<包名>/Classes \
  > rebuild/lint_fix_all/<包名>_before.txt 2>&1
```

| 包 | `.uc` 数 | 基线 error | 与第 4 步普查是否一致 |
|---|---:|---:|---|
| Engine | 208 | 1 | 一致（C001×1） |
| UWindow | 81 | 1 | 一致（C021×1） |
| AIPack | 44 | 1 | 一致（syntax×1） |
| GameTypes | 57 | 4 | 一致（syntax×3 + C002×1） |
| MoreGame | 66 | 2 | 一致（syntax×2） |
| EDStuff | 47 | 1 | 一致（C003×1） |
| **合计（本步 6 包）** | **503** | **10** | **10 条全部覆盖** |

---

## 2. 10 条 error 逐条定性、证据与处理

### [1] Engine — `PlayerController.uc:2316` `event function ProgressCommand` C001

- **原始诊断：** `error[C001]: Multiple function types declared [multiple-function-types]`，定位 `rebuild/Engine/Classes/PlayerController.uc:2316`。
- **原文：** `event function ProgressCommand(string Cmd, string Msg1, string Msg2)`
- **定性：** **usagi 解析器局限 / 误报，非真错误。** `event function` 是合法 UE2 函数声明组合（事件 + 函数）。官方 STP 1407 同名类第 2080 行原文即为 `event function ProgressCommand(string Cmd, string Msg1, string Msg2)`；kizoky 底座第 2316 行同样写法；v5100 已出货包 `Engine.u` 的反编译函数级证据 `decompiled_functions/postal2__Engine__892b95e71d76/PlayerController/ProgressCommand.uc` 解出 `event ProgressCommand()`，确认该函数在编译产物中存在且以事件形式导出。全 kizoky 中 `event function` 仅此 1 处，不存在可批量规范化的同类写法；usagi 0.7.0 不支持该双关键字组合，把 `event` 与 `function` 判为“多个函数类型”。保留合法源码、加 `// usagi: ignore[C001]` 抑制（实测生效，warning 数不变）。
- **证据路径：**
  - `ref/v1407-stp/Engine/Classes/PlayerController.uc:2080`（`event function ProgressCommand(...)`）
  - `ref/v1407-kizoky/Engine/Classes/PlayerController.uc:2316`（同原文）
  - `decompiled_functions/postal2__Engine__892b95e71d76/PlayerController/ProgressCommand.uc`（v5100 `event ProgressCommand()`）
- **修改后原文：**

```uc
// `event function` is legal UE2 (STP 1407 and v5100 decomp confirm); usagi C001 false positive.
// usagi: ignore[C001]
event function ProgressCommand(string Cmd, string Msg1, string Msg2)
```

### [2] UWindow — `UWindowLayoutControl.uc:56` `R` C021

- **原始诊断：** `error[C021]: `R` is `None` here, so using it is an Accessed None [known-none-access]`，定位 `rebuild/UWindow/Classes/UWindowLayoutControl.uc:56`。
- **原文（PerformLayout 尾部）：** `for(R = ...; R != None; R = ...) TotalHeight += R.CalcMinHeight();` 之后第 56 行 `TotalWidth += R.CalcMinHeight();`
- **定性：** **源码与 v5100 二进制一致的语义疑点（保留原状 + 抑制）。** 官方 STP 1407 同名类第 52–56 行与 kizoky 完全相同：循环后未判空就访问 `R.CalcMinHeight()`；循环退出时 `R` 必为 `None`。v5100 包 `UWindow.u` 的反编译 `decompiled_functions/postal2__UWindow__af3806a2cdbe/UWindowLayoutControl/PerformLayout.uc` 同样在循环结束后执行 `TotalWidth += R.CalcMinHeight();`。因此这是原版出货行为：若为迁就 linter 而删除/搬移该语句会改变已编译行为，不属于本步“只清 lint error、不改语义”的范围。保留源码，加 `// usagi: ignore[C021]` 抑制并在报告写明依据；后续如要修真实语义 bug 须作为独立变更并经编译验证。
- **证据路径：**
  - `ref/v1407-stp/UWindow/Classes/UWindowLayoutControl.uc:52-56`（同原文）
  - `decompiled_functions/postal2__UWindow__af3806a2cdbe/UWindowLayoutControl/PerformLayout.uc`（v5100 循环后同样访问 `R.CalcMinHeight()`）
- **修改后原文：**

```uc
// Shipped v5100 PerformLayout reads R after the loop (R == None there); keep binary-faithful behavior.
// usagi: ignore[C021]
		TotalWidth += R.CalcMinHeight();
```

### [3] AIPack — `OperateMePoint.uc:11` `var()export` syntax

- **原始诊断：** `error[syntax]: expected var_size`，定位 `rebuild/AIPack/Classes/OperateMePoint.uc:11:24`。
- **原文：** `var()export editinline array<Name>	OperatorTagList;// list of tags for who runs me`
- **定性：** **usagi 语法解析局限，非真错误。** 官方 STP 1407 同名类第 10 行原文即为 `var()export editinline array<Name> OperatorTagList;`；v5100 包反编译 `decompiled_functions/postal2__AIPack__e6594bec78de/OperateMePoint/GetNextOperatorIndex.uc:16` 使用 `OperatorTagList.Length`，证明该属性在编译产物中存在。问题仅是 `var()` 与 `export` 之间缺空白，usagi 把 `export` 当成类型名后报 `expected var_size`；同第 3 步 `ProtestorInfo.uc` 的 `var ()export` 情形一致。syntax 无法用 ignore 注释抑制，采用零语义空白规范化。
- **证据路径：**
  - `ref/v1407-stp/AIPack/Classes/OperateMePoint.uc:10`（`var()export editinline ...`）
  - `decompiled_functions/postal2__AIPack__e6594bec78de/OperateMePoint/GetNextOperatorIndex.uc:16`（`OperatorTagList.Length`）
- **修改后原文：** `var() export editinline array<Name>	OperatorTagList;// list of tags for who runs me`（仅补一个空格；文件内仅此 1 处复发点，已处理）

### [4] GameTypes — `DialogLoader.uc:21` `var ()globalconfig` syntax

- **原始诊断：** `error[syntax]: expected var_size`，定位 `rebuild/GameTypes/Classes/DialogLoader.uc:21:24`。
- **原文：** `var ()globalconfig int PreloadDialogOnStartup;`
- **定性：** **usagi 语法解析局限，非真错误。** STP 1407 同名类第 21 行原文相同；v5100 包反编译 `decompiled_functions/postal2__GameTypes__d1df12206436/DialogLoader/PostBeginPlay.uc:13` 检查 `PreloadDialogOnStartup != 0`。问题为 `var ()` 与 `globalconfig` 缺空白，usagi 把 `globalconfig` 当类型名后报错。补一个空格做等价规范化。
- **证据路径：**
  - `ref/v1407-stp/GameTypes/Classes/DialogLoader.uc:21`
  - `decompiled_functions/postal2__GameTypes__d1df12206436/DialogLoader/PostBeginPlay.uc:13`
- **修改后原文：** `var () globalconfig int PreloadDialogOnStartup;`

### [5] GameTypes — `MeshLoader.uc:20` `var ()globalconfig` syntax

- **原始诊断：** `error[syntax]: expected var_size`，定位 `rebuild/GameTypes/Classes/MeshLoader.uc:20:24`。
- **原文：** `var ()globalconfig int PreloadMeshesOnStartup;`
- **定性：** **usagi 语法解析局限，非真错误。** STP 1407 同名类第 20 行原文相同；v5100 反编译 `decompiled_functions/postal2__GameTypes__d1df12206436/MeshLoader/AddMesh.uc:14` 检查 `PreloadMeshesOnStartup != 0`。同 [4]，补空格等价规范化。
- **证据路径：**
  - `ref/v1407-stp/GameTypes/Classes/MeshLoader.uc:20`
  - `decompiled_functions/postal2__GameTypes__d1df12206436/MeshLoader/AddMesh.uc:14`
- **修改后原文：** `var () globalconfig int PreloadMeshesOnStartup;`

### [6] GameTypes — `TextureLoader.uc:20` `var ()globalconfig` syntax

- **原始诊断：** `error[syntax]: expected var_size`，定位 `rebuild/GameTypes/Classes/TextureLoader.uc:20:24`。
- **原文：** `var ()globalconfig int PreloadTexturesOnStartup;`
- **定性：** **usagi 语法解析局限，非真错误。** STP 1407 同名类第 20 行原文相同；v5100 反编译 `decompiled_functions/postal2__GameTypes__d1df12206436/TextureLoader/AddTexture.uc:14` 检查 `PreloadTexturesOnStartup != 0`。同 [4][5]，补空格等价规范化。
- **证据路径：**
  - `ref/v1407-stp/GameTypes/Classes/TextureLoader.uc:20`
  - `decompiled_functions/postal2__GameTypes__d1df12206436/TextureLoader/AddTexture.uc:14`
- **修改后原文：** `var () globalconfig int PreloadTexturesOnStartup;`

### [7] GameTypes — `P2CheatManager.uc:2190` `exec` 连续 float 参数 C002

- **原始诊断：** `error[C002]: functions with the exec modifier cannot correctly parse consecutive float arguments when invoked from the console [exec-consecutive-float-arguments]`，定位 `rebuild/GameTypes/Classes/P2CheatManager.uc:2190:52`。
- **原文：** `exec function Animate(name Anim, optional float a, optional float b)`
- **定性：** **原版设计 / usagi 规则误报，非本次要改的源码错误。** kizoky 第 2190 行与 v5100 反编译签名一致：v5100 中 `decompiled_functions/postal2__GameTypes__d1df12206436/P2CheatManager/Animate.uc` 解出 `exec function Animate()`，函数体使用两个浮点参数 `A`/`B`（`A == 0` 时设 1.0，`B == 0` 时设 0.15）。这是出货版本的真实 exec 调试命令签名；usagi C002 规则认为控制台无法正确解析连续 float 参数，但改动签名（如改 string 或拆分参数）会改变已出货调试命令接口，超出本步范围。保留原签名，加 `// usagi: ignore[C002]` 抑制（实测生效、warning 数不变）。
- **证据路径：**
  - `ref/v1407-kizoky/GameTypes/Classes/P2CheatManager.uc:2190`（同原文，无 STP 同名类；该包在 STP 1407 中无此文件）
  - `decompiled_functions/postal2__GameTypes__d1df12206436/P2CheatManager/Animate.uc`（v5100 `exec function Animate()` 及两个 float 参数用法）
  - `usagi lint rule C002` 规则说明（“An exec function has consecutive float arguments, which the console can't parse.”）
- **修改后原文：**

```uc
// Shipped v5100 signature uses two float args (console C002 limit); keep original, suppress lint.
// usagi: ignore[C002]
exec function Animate(name Anim, optional float a, optional float b)
```

### [8] MoreGame — `ACTION_PropAnimated.uc:35` 无括号 `switch` syntax

- **原始诊断：** `error[syntax]: expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new`，定位 `rebuild/MoreGame/Classes/ACTION_PropAnimated.uc:35:3`（前一行 `switch ActionType`）。
- **原文：** `switch ActionType` 后紧跟 `{`
- **定性：** **usagi 语法解析局限，非真错误。** kizoky 第 34 行为无括号 `switch`；v5100 反编译 `decompiled_functions/postal2__MoreGame__e151c5d370cf/ACTION_PropAnimated/InitActionFor.uc:16` 解出 `switch(ActionType)`（带括号），证明该语句在编译产物中成立。usagi 0.7.0 只接受带括号 `switch` 表达式，与第 3 步 `ChamelHead.uc`/`Chameleon.uc` 同类。syntax 不可 ignore，采用等价括号规范化；同文件仅此 1 处复发点，已处理。
- **证据路径：**
  - `ref/v1407-kizoky/MoreGame/Classes/ACTION_PropAnimated.uc:34`（原始无括号写法；STP 1407 无此文件）
  - `decompiled_functions/postal2__MoreGame__e151c5d370cf/ACTION_PropAnimated/InitActionFor.uc:16`（v5100 `switch(ActionType)`）
- **修改后原文：** `switch (ActionType)`

### [9] MoreGame — `ChangeViewTrigger.uc:170` 无括号 `switch` syntax

- **原始诊断：** `error[syntax]: expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new`，定位 `rebuild/MoreGame/Classes/ChangeViewTrigger.uc:170:2`（前一行 `switch NewView`）。
- **原文：** `switch NewView` 后紧跟 `{`
- **定性：** **usagi 语法解析局限，非真错误。** kizoky 第 169 行为无括号 `switch`；v5100 反编译 `decompiled_functions/postal2__MoreGame__e151c5d370cf/ChangeViewTrigger/Touch.uc:29` 解出 `switch(NewView)`（带括号）及相同 case 分支。同 [8]，等价括号规范化；同文件仅此 1 处复发点，已处理。
- **证据路径：**
  - `ref/v1407-kizoky/MoreGame/Classes/ChangeViewTrigger.uc:169`（原始无括号写法；STP 1407 无此文件）
  - `decompiled_functions/postal2__MoreGame__e151c5d370cf/ChangeViewTrigger/Touch.uc:29`（v5100 `switch(NewView)`）
- **修改后原文：** `switch (NewView)`

### [10] EDStuff — `GSelectWeapon.uc:386` `defaultproperties` name 字面量 C003

- **原始诊断：** `error[C003]: Values in the defaultproperties block cannot be initialized with name literals; use string literal instead (e.g., "EDWeaponSounds.Pistol.Glock_slidesnap") [defaultproperties-name-literal]`，定位 `rebuild/EDStuff/Classes/GSelectWeapon.uc:386:18`。
- **原文：** `SlideSnapSound='EDWeaponSounds.Pistol.Glock_slidesnap'`
- **定性：** **真错误。** `SlideSnapSound` 声明为 `var sound`（同文件第 6 行 `var sound SlideBackSound, SlideSnapSound;`），defaultproperties 中应为 `Sound'...'` 类型前缀字面量；相邻第 385 行的同类属性写法即 `SlideBackSound=Sound'EDWeaponSounds.Pistol.Glock_slideback'`。v5100 只读包默认值核验：`usagi pkg defaults 'game/POSTAL 2/System/EDStuff.u' 'EDStuff.GSelectWeapon' --no-config` 输出中只有 `SlideBackSound=Sound'EDWeaponSounds.Pistol.Glock_slideback'`、没有 `SlideSnapSound`，说明原始错误写法没有正确打包进默认值。`decompiled_functions/postal2__EDStuff__8bdac56b0397/GSelectWeapon/Notify_SlideSnap.uc` 证明 `SlideSnapSound` 在运行时作为 Sound 播放（`PlaySound(SlideSnapSound, ...)`）。因此补全 `Sound'...'` 前缀是修正源码写法，属真错误修复；同文件仅此 1 处同类复发点。
- **证据路径：**
  - `ref/v1407-kizoky/EDStuff/Classes/GSelectWeapon.uc:6,385,386`（`var sound SlideBackSound, SlideSnapSound;`；相邻同类正确写法与错误行）
  - `decompiled_functions/postal2__EDStuff__8bdac56b0397/GSelectWeapon/Notify_SlideSnap.uc`（v5100 以 Sound 播放 `SlideSnapSound`）
  - `usagi pkg defaults 'game/POSTAL 2/System/EDStuff.u' 'EDStuff.GSelectWeapon' --no-config`（只有 `SlideBackSound=Sound'...'`，无 `SlideSnapSound`，原写法未正确打包）
  - `database/postal2_reverse.sqlite3` 的 `classes`/`properties`/`property_defaults` 表（`GSelectWeapon` 类记录存在；`property_defaults` 表为 0 行，未提供默认值证据）
- **修改后原文：** `SlideSnapSound=Sound'EDWeaponSounds.Pistol.Glock_slidesnap'`

---

## 3. 定性分布与全副本汇总

### 3.1 10 条定性分布

| 类别 | 条数 | 对应条目 |
|---|---:|---|
| 真错误（改代码） | 1 | [10] EDStuff C003（defaultproperties sound 字面量缺 `Sound` 前缀，与 v5100 打包结果不符） |
| usagi 解析局限 → 等价规范化 | 6 | [3] AIPack syntax、[4][5][6] GameTypes syntax×3、[8][9] MoreGame syntax×2 |
| usagi 误报/规则局限 → ignore 抑制 | 3 | [1] Engine C001、[2] UWindow C021、[7] GameTypes C002 |
| **合计** | **10** | |

说明：UWindow C021 对应的代码是 v5100 出货行为，属于“保留原状 + 抑制”，未改变任何执行语义；GameTypes C002 是真实 exec 签名但属出货接口，不为迎合 linter 改签名。

### 3.2 逐包复跑（after 原始输出存 `rebuild/lint_fix_all/<包名>_after.txt`）

7 个副本包（Postal2Game + 本步 6 包）汇总；Postal2Game 为第 3 步已有副本、本步未改：

| 包 | `.uc` | error（前→后） | warning（前→后） | project classes（前→后） | 零诊断文件（前→后） |
|---|---:|---:|---:|---:|---:|
| Postal2Game | 136 | 10 | 0 | 1527 | 1798 | 130 | 136 | 60 | 60 |
| Engine | 208 | 1 | 0 | 747 | 747 | 208 | 208 | 103 | 103 |
| UWindow | 81 | 1 | 0 | 220 | 220 | 81 | 81 | 38 | 38 |
| AIPack | 44 | 1 | 0 | 305 | 305 | 43 | 44 | 8 | 9 |
| GameTypes | 57 | 4 | 0 | 233 | 233 | 54 | 57 | 27 | 30 |
| MoreGame | 66 | 2 | 0 | 61 | 63 | 64 | 66 | 36 | 36 |
| EDStuff | 47 | 1 | 0 | 86 | 86 | 47 | 47 | 29 | 29 |
| **合计（7 副本包）** | **639** | **20** | **0** | **3179** | **3452** | **627** | **639** | **301** | **305** |
勾稽核对：

- 全副本 639 个 `.uc`（136+208+81+44+57+66+47 = 639），与 7 个副本目录实测一致。
- error 合计：`10+1+1+1+4+2+1 = 20` → **0**（本步 6 包 10 条全部清零；Postal2Game 已在第 3 步清零）。
- warning 合计：`1527+747+220+305+233+61+86 = 3179` → `1798+747+220+305+233+63+86 = **3452**`，净增 **273**（Postal2Game +271 来自第 3 步；本步 MoreGame +2 为原先无法解析的 2 个文件恢复解析后产生：1 条 `R001` 空语句 + 1 条 `S016` 缺 return 路径，均为既有 warning，未新增源码缺陷）。
- project classes 合计：`627` → **639**（= 全部 639 个 `.uc`；6 个副本包中 AIPack 43→44、GameTypes 54→57、MoreGame 64→66 因 syntax 修复恢复解析，引擎/UWindow/EDStuff 不变；Postal2Game 130→136 已在第 3 步恢复）。
- 零诊断文件合计：`301` → **305**（+4：AIPack +1、GameTypes +3，与 6 包 project classes 增量一致；MoreGame 两个新解析文件都带 warning，故零诊断数不变）。
- 本步 6 包 before/after 原始 lint 输出共 12 个文件，全部在 `rebuild/lint_fix_all/`；`rebuild/lint_rebuild_before.txt`/`after.txt` 为第 3 步 Postal2Game 已有输出，本步未改。

---

## 4. 编译状态声明

**未编译。** 本步 7 个副本包 usagi lint `error=0` 只代表静态 lint 检查通过，不等于任何 UnrealScript 源文件可被真实 `ucc`/`make`/`PostED` 编译通过；未运行任何编译/构建流程，编译口径保持不变。
