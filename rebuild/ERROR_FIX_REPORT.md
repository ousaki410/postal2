# POSTAL 2 重构试点第 3 步 — Postal2Game usagi error 级诊断与修复报告

**日期：** 2026-12-15  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `0a12efda9a374fe67f5a392e5d0347aacd5904bf`（`Add usagi lint assessment for Postal2Game rebuild pilot`）  
**分支：** `rebuild/postal2game-pilot`  
**工具：** DarklightGames/usagi `v0.7.0`（沿用第 2 步已校验的 Linux x86_64 gnu 二进制）  
**编译状态：** **未编译**。本报告仅记录 usagi lint 静态诊断、源码规范化/抑制结果；lint `error=0` 不等于通过 UnrealScript 编译，未运行 `ucc`/`make`/`PostED`。

---

## 0. 开工核验与操作边界

```text
$ git log -1 --format='%H %s'
0a12efda9a374fe67f5a392e5d0347aacd5904bf Add usagi lint assessment for Postal2Game rebuild pilot

$ git branch --show-current
rebuild/postal2game-pilot
```

- 从 `ref/v1407-kizoky/Postal2Game/Classes/` 复制全部 **136 个 `.uc`** 到 `rebuild/Postal2Game/Classes/`；`ref/` 目录内另有 2 个非 `.uc` 条目（`Postal2Game.upkg`、`vssver.scc`）未复制。
- 复制初始状态用 `diff -rq` 核对：除上述 2 个未复制条目外与底座一致；后续所有源码修改仅发生在 `rebuild/Postal2Game/Classes/` 副本。
- 未修改 `ref/` 原始底座、未修改 `game/`、未触碰封存证据包或 89 行 unresolved register；未下载、未安装新工具，仅使用已经校验的 usagi v0.7.0 二进制。
- 本步未触碰 `main`，未将任何提交合并回 `main`；产出只留在 `rebuild/postal2game-pilot` 分支。

---

## 1. 结果总览

### 1.1 修复前后指标

| 指标 | 修复前 | 修复后 |
|---|---:|---:|
| `error` 总数 | **10** | **0** |
| `warning` 总数 | **1527** | **1798** |
| 总诊断数 | 1537 | 1798 |
| 零诊断文件数（共 136 个 `.uc`） | **60** | **60** |
| 有任意诊断的文件数 | 76 | 76 |
| 含 `error` 的文件数 | 9 | 0 |
| 无 `error` 的文件数 | 127 | 136 |
| usagi project 类数 | **130 classes** | **136 classes** |
| 继承项目外类的类数 | 80 | 83 |
| usagi lint 退出码 | 1 | 1 |

说明：修复后退出码仍为 `1` 是因为 usagi lint 在仍有 warning 时也返回非零，不是仍有 error；修复后 `error` 计数为 **0**。

`warning` 从 1527 增加到 1798（+271）的原因：修复前 6 个只有 `error[syntax]`、未能完成解析的文件（`ChamelHead.uc`、`Chameleon.uc`、`GameState.uc`、`P2GameInfo.uc`、`P2Player.uc`、`ProtestorInfo.uc`）在语法被 usagi 接受后终于进入 lint 分析，分别产出 2、5、59、44、155、6 条 warning，合计 271 条。另 3 个原本已能解析的 error 文件（`LambController.uc` 85、`P2GameInfoSingle.uc` 154、`P2PowerupPickup.uc` 19）修复前后 warning 数不变。本步目标只处理 `error` 级诊断，未批量清理 warning；warning 增加不是新增源码缺陷。

### 1.2 分类处理结果

| 类别 | error 条数 | 处理方式 | 处理后 error |
|---|---:|---|---:|
| 真错误 `C003 defaultproperties-name-literal` | 1 | 修正 defaultproperties 的非法名字字面量写法 | 0 |
| 非真错误/语义分析误报 `C023 missing-argument` | 1 | 保留合法代码，加带说明的 `// usagi: ignore[C023]` | 0 |
| 非真错误/语义分析误报 `C025 type-mismatch` | 2 | 保留合法代码，加带说明的 `// usagi: ignore[C025]` | 0 |
| usagi 语法解析局限 `syntax` | 6 | 最小规范化到语义等价的合法 UE2 语法形式（并同步处理同文件隐藏复发点） | 0 |
| **合计** | **10** | | **0** |

### 1.3 原始 lint 输出文件与运行命令

```bash
USAGI=/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi

# 修复前（复制完成、尚未修改任何 .uc 时）：
"$USAGI" lint --no-config --color never --statistics \
  rebuild/Postal2Game/Classes > rebuild/lint_rebuild_before.txt 2>&1

# 修复后（全部修改与 ignore 注释完成后，用完全相同命令重跑）：
"$USAGI" lint --no-config --color never --statistics \
  rebuild/Postal2Game/Classes > rebuild/lint_rebuild_after.txt 2>&1
```

| 原始输出文件 | 大小 | 行数 | SHA-256 | 退出码 |
|---|---:|---:|---|---:|
| `rebuild/lint_rebuild_before.txt` | 501,459 bytes | 12,474 | `b6b813c1a8f4bbe750eaf2200a3e4ce2e00f18050b6c6db4ab4b0b47d4f8a761` | 1 |
| `rebuild/lint_rebuild_after.txt` | 590,664 bytes | 14,649 | `16ce1d8b33c9ee5592b1eff30e4ab8753144cd3c680b09e4281b7695dd746a98` | 1（仅剩 warning） |

修复前原始输出末尾统计（错误类与 project）：

```text
C003   defaultproperties-name-literal                  1 problems in      1 files
C023   missing-argument                                1 problems in      1 files
C025   type-mismatch                                   2 problems in      1 files
syntax syntax-error                                    6 problems in      6 files
project: 130 classes
  classes that extend a class that isn't in the project: 80
```

修复后原始输出中已无任何 `error[...]` 行；`C003`、`C023`、`C025`、`syntax` 统计行均消失，末尾保留：

```text
project: 136 classes
  classes that extend a class that isn't in the project: 83
```

注：`classes that extend a class that isn't in the project` 从 80 变成 83，是因为 6 个新被解析的类中有 3 个继承关系被 usagi 纳入 project 统计，并非新增源码类或删改了继承关系。

### 1.4 改动文件清单

136 个 `.uc` 中只改了 **9 个**（127 个保持字节完全一致），全部位于 `rebuild/Postal2Game/Classes/`：

| 文件 | 修复前 warning / error | 修改内容 | 修复后 warning / error |
|---|---:|---|---:|
| `ChamelHead.uc` | 0 / 1 | 2 处 `switch` 表达式加括号（含隐藏点第 369 行） | 2 / 0 |
| `Chameleon.uc` | 0 / 1 | 2 处 `switch` 表达式加括号（含隐藏点第 719 行） | 5 / 0 |
| `GameState.uc` | 0 / 1 | 4 个 struct 成员移除 `travel` 修饰符（含 3 个隐藏点） | 59 / 0 |
| `LambController.uc` | 85 / 1 | `defaultproperties` 中 `MyOldState='Thinking'` → `"Thinking"` | 85 / 0 |
| `P2GameInfo.uc` | 0 / 1 | `struct MatSwap{` → `struct MatSwap {` | 44 / 0 |
| `P2GameInfoSingle.uc` | 154 / 2 | 2 处 `Goto('Begin');` 前加说明与 `ignore[C025]`（不改语句） | 154 / 0 |
| `P2Player.uc` | 0 / 1 | 15 个 `array<localized string>` 声明规范为 `localized array<string>` | 155 / 0 |
| `P2PowerupPickup.uc` | 19 / 1 | `trig = Trigger(Other);` 前加说明与 `ignore[C023]`（不改语句） | 19 / 0 |
| `ProtestorInfo.uc` | 0 / 1 | 2 处 `var ()export` → `var () export`（含隐藏点第 27 行） | 6 / 0 |

---

## 2. 10 条 error 逐项诊断与处理

### [1] `ChamelHead.uc:257:4` — `error[syntax]`（`switch Rand(4)` 触发）

- **原始诊断：**

```text
error[syntax]: expected array_access, member_access, call, monadic_post_verb, or dyadic_verb
   --> rebuild/Postal2Game/Classes/ChamelHead.uc:257:4
    |
257 |             {
    |             ^
    |
```

- **原始文本（第 256–257 行）：**

```uc
		switch Rand(4)
		{
```

- **诊断：** **usagi 语法解析局限，非真错误。** 这是 UE2 合法的无括号 `switch` 表达式写法；官方 STP 1407 源码同名类中也有完全相同的 `switch Rand(4)`；v5100 函数级反编译显示对应函数是对 0–3 随机数做 `switch` 分支。usagi 0.7.0 要求 `switch` 后表达式带括号，因此把下一行 `{` 报成语法错误。已实测 `// usagi: ignore[syntax]`、`ignore-file[syntax]` 及配置忽略均不能抑制 syntax 诊断，且要让 project 类数达到 136、error=0，必须让该文件通过解析。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/ChamelHead.uc:251`：`switch Rand(4)`（官方 STP 同名类同样写法）
  - `decompiled_functions/Postal2Game/ChamelHead/Assign.uc:22`：`switch(__NFUN_167__(4))`（v5100 中确为 0–3 随机 `switch`）
  - 同文件隐藏复发点：副本第 369 行 `switch RaceStr`；对应 `ref/v1407-stp/Postal2Game/Classes/ChamelHead.uc:364` 同样为 `switch RaceStr`
- **处理及理由：** 将表达式括起来为 UE2 标准且语义完全等价的 `switch (Rand(4))`，以最小改动规避 usagi 解析器限制；同时把同文件隐藏的第 369 行 `switch RaceStr` 规范为 `switch (RaceStr)`，避免修掉第一处后再次报错。未改变分支条件、执行顺序或任何标识符。
- **修改后文本：**

```uc
256:		switch (Rand(4))
369:	switch (RaceStr)
```

---

### [2] `Chameleon.uc:552:5` — `error[syntax]`（`switch Race` 触发）

- **原始诊断：**

```text
error[syntax]: expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new
   --> rebuild/Postal2Game/Classes/Chameleon.uc:552:5
    |
552 |                 {
    |                 ^
    |
```

- **原始文本（第 551–552 行）：**

```uc
			switch Race
			{
```

- **诊断：** **usagi 语法解析局限，非真错误。** 官方 STP 1407 同名类第 524 行同样为 `switch Race`；v5100 函数级反编译中对应逻辑为 `switch(Race)`，按 `case 2..6` 等分支处理种族；usagi 仅不接受无括号 `switch` 写法。syntax 诊断无法用 ignore 注释/配置抑制，需按等价合法语法规范化。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/Chameleon.uc:524`：`switch Race`
  - `decompiled_functions/Postal2Game/Chameleon/UseSkin.uc:52`：`switch(Race)`，其后为 `case 2:` 等种族分支
  - 同文件隐藏复发点：副本第 719 行 `switch RaceStr`；对应 `ref/v1407-stp/Postal2Game/Classes/Chameleon.uc:690` 同样为 `switch RaceStr`
- **处理及理由：** 将 `switch Race` 改为标准等价形式 `switch (Race)`；同步将隐藏的第 719 行 `switch RaceStr` 改为 `switch (RaceStr)`。仅增加括号，不改变条件或分支逻辑。
- **修改后文本：**

```uc
551:			switch (Race)
719:	switch (RaceStr)
```

---

### [3] `GameState.uc:528:18` — `error[syntax]`（`var travel name VarName;`）

- **原始诊断：**

```text
error[syntax]: expected var_size
   --> rebuild/Postal2Game/Classes/GameState.uc:528:18
    |
528 |     var travel name VarName;        // Name of dynamic game variable
    |                     ^
    |
```

- **原始文本（第 526–532 行）：**

```uc
struct DynamicGameStateVariable
{
	var travel name VarName;		// Name of dynamic game variable
	var travel float Value;			// Numeric value of dynamic game variable
	var travel string sValue;		// String value of dynamic game variable
	var travel bool bDayOnly;		// If true, delete variable at the end of the day
};
```

- **诊断：** **usagi 语法解析局限，非真错误（源与 linter 语法覆盖分歧）。** usagi 0.7.0 的 struct 成员解析不接受 `var travel <type> <name>;` 修饰符顺序，把 `travel` 当作类型名，随后在 `VarName` 处报 `expected var_size`。`DynamicGameStateVariable` 是 v5100 中实际存在的结构：v5100 反编译的 `SetDynamicVariable`、`CompareDynamicVariable` 等函数均直接访问 `GameStateVariables[i].VarName/.Value/.sValue/.bDayOnly`；kizoky 底座中 `var travel` 写在结构体成员上仅此一处。第 2 步已确认 STP 1407 同名类尚无该结构（属于后续版本新增特性），故这里用 v5100 反编译函数和底座源本身作为证据。该 syntax 诊断无法通过 ignore 注释抑制，且目标要求 error=0 与 136 类全部被解析，因此采用最小语法规范化。
- **证据路径：**
  - `decompiled_functions/Postal2Game/GameState/SetDynamicVariable.uc:21,39,46,58,81`：`GameStateVariables[i].VarName`、`.sValue`、`.Value`、`.bDayOnly` 的使用
  - `decompiled_functions/Postal2Game/GameState/CompareDynamicVariable.uc:20,22,23`：`GameStateVariables[i].VarName`、`.Value`、`.sValue` 的使用
  - `ref/v1407-kizoky/Postal2Game/Classes/GameState.uc:526-532,555`：原声明及紧随其后的外层 `var travel array<DynamicGameStateVariable> GameStateVariables;`
  - `ref/v1407-stp/Postal2Game/Classes/GameState.uc`：STP 1407 无 `DynamicGameStateVariable`（该结构为 5100 新增，已用 grep 核对无匹配）
- **处理及理由：** 去掉 4 个结构体成员上的 `travel` 修饰符，保留成员名、类型、注释与顺序；同时保留承载跨关持久化的外层声明 `var travel array<DynamicGameStateVariable> GameStateVariables;` 不变。共处理 4 行（第 528 行报错点及 3 个同类隐藏成员）。改动仅为使 usagi 接受该 struct 声明，不增删字段、不改函数逻辑。
- **修改后文本：**

```uc
526: struct DynamicGameStateVariable
527: {
528: 	var name VarName;		// Name of dynamic game variable
529: 	var float Value;			// Numeric value of dynamic game variable
530: 	var string sValue;		// String value of dynamic game variable
531: 	var bool bDayOnly;		// If true, delete variable at the end of the day
532: };
555: var travel array<DynamicGameStateVariable> GameStateVariables;	// Various gamestate variables that can be defined dynamically by level designers.
```

---

### [4] `LambController.uc:2936:13` — `error[C003]`（真错误）

- **原始诊断：**

```text
error[C003]: Values in the defaultproperties block cannot be initialized with name literals; use string literal instead (e.g., "Thinking") [defaultproperties-name-literal]
    --> rebuild/Postal2Game/Classes/LambController.uc:2936:13
     |
2936 |     MyOldState='Thinking'
     |                ^^^^^^^^^^
     |
```

- **原始文本（第 2934–2938 行）：**

```uc
defaultproperties
{
	MyOldState='Thinking'
	TermSound = Sound'WeaponSounds.Match_Light'
}
```

- **诊断：** **真错误。** `MyOldState` 是 `name` 类型属性，函数体内写 `MyOldState='Thinking';` 是合法的名字字面量赋值，但在 `defaultproperties` 块中不能使用单引号名字字面量；正确写法是双引号字符串字面量 `"Thinking"`。证据还显示原写法编译后的实际默认值并不是 `Thinking`：只读检查 v5100 已出货包 `game/POSTAL 2/System/Postal2Game.u`，usagi 解出 `LambController` 的默认属性为 `MyOldState="'"`（值仅为单引号本身），而同为 `name` 属性、源码用双引号的 `P2DualWieldWeapon.LeftHandBoneName="Bip01 L UpperArm"` 在包中正确解出 `"Bip01 L UpperArm"`。这说明原 `defaultproperties` 行确实把默认 `MyOldState` 写坏了，属源错误而非 linter 误报。
- **证据路径：**
  - `ref/v1407-kizoky/Postal2Game/Classes/LambController.uc:55`：`var name MyOldState;`；第 2457 行函数体内合法赋值 `MyOldState='Thinking';`
  - `ref/v1407-stp/Postal2Game/Classes/LambController.uc:55`：同样声明 `var name MyOldState;`；`:2853` 同样存在遗留错误行 `MyOldState='Thinking'`（官方旧源同病，不是新引入问题）
  - `decompiled_functions/Postal2Game/LambController/EndState_1.uc:26`：`MyOldState = 'Thinking';`（v5100 逻辑中旧状态默认意图为 `Thinking`）；`ComeOutOfStasis.uc:13`、`DoLeaveState_1.uc:12`、`GotoStateSave.uc:18` 等使用 `MyOldState` 进行状态保存/恢复
  - `database/postal2_reverse.sqlite3` 查询结果：`LambController | MyOldState | name | var name MyOldState;`（`properties` 表与 `classes` 表联查）
  - v5100 包只读核验命令与输出：`usagi pkg defaults 'game/POSTAL 2/System/Postal2Game.u' 'Postal2Game.LambController' --no-config` → `MyOldState="'"`；对照 `Postal2Game.P2DualWieldWeapon` → `LeftHandBoneName="Bip01 L UpperArm"`，源码 `ref/v1407-kizoky/Postal2Game/Classes/P2DualWieldWeapon.uc:26,726` 声明 `var name LeftHandBoneName;` 且用双引号默认值
- **处理及理由：** 按 usagi C003 规则和 v5100 实际打包行为，把该行改为双引号字符串字面量 `MyOldState="Thinking"`，使 `name` 属性默认值正确初始化为状态名 `Thinking`；函数体第 2457 行的 `MyOldState='Thinking';` 属合法表达式，保持不动。
- **修改后文本：**

```uc
2934: defaultproperties
2935: {
2936: 	MyOldState="Thinking"
2937: 	TermSound = Sound'WeaponSounds.Match_Light'
2938: }
```

---

### [5] `P2GameInfo.uc:153:8` — `error[syntax]`（`struct MatSwap{`）

- **原始诊断：**

```text
error[syntax]: expected struct_modifier
   --> rebuild/Postal2Game/Classes/P2GameInfo.uc:153:8
    |
153 | struct MatSwap{
    |        ^
    |
```

- **原始文本（第 153 行）：**

```uc
struct MatSwap{
```

- **诊断：** **usagi 语法解析局限，非真错误。** 唯一问题是结构体名与左花括号之间没有空格；UE2 词法层面 `MatSwap` 与 `{` 是两个独立 token，官方 STP 1407 同名类第 117 行也是完全相同的 `struct MatSwap{`。usagi 需要名字后空白才能识别 struct 声明。v5100 反编译的 `CheckStaticMesh` 使用 `MatSwaps[i].OrigMat` / `.NewMat`，确认结构和字段在编译产物中存在。syntax 无法 suppress，应做零语义变化的空白规范化。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/P2GameInfo.uc:117`：`struct MatSwap{`（官方 STP 同样写法）
  - `decompiled_functions/Postal2Game/P2GameInfo/CheckStaticMesh.uc:23,26,28`：`MatSwaps.Length`、`MatSwaps[i].OrigMat`、`MatSwaps[i].NewMat`
- **处理及理由：** 仅在 `MatSwap` 与 `{` 之间补一个空格：`struct MatSwap {`。不改变结构名、字段、布局或任何语义。
- **修改后文本：**

```uc
153: struct MatSwap {
154: 	var Material OrigMat;
155: 	var Material NewMat;
```

---

### [6] `P2GameInfoSingle.uc:4912:7` — `error[C025]`（state 内第一处 `Goto('Begin');`）

- **原始诊断：**

```text
error[C025]: argument `LevelName` of `Goto` is a `string`, not a `name` [type-mismatch]
    --> rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:4912:7
     |
4912 |     Goto('Begin');
     |          ^^^^^^^
     |
```

- **原始文本（第 4907–4913 行）：**

```uc
state Running
{
Begin:
	Sleep(REVIVE_CHECK_TIME);
	CheckToRevivePawns();
	Goto('Begin');
}
```

- **诊断：** **usagi 语义分析误报，非真错误。** `state Running` 的 `Begin:` 标签之后 `Goto('Begin');` 是 UnrealScript state code 内置的标签跳转写法（`'Begin'` 是 name 标签，紧跟 `Begin:`）。同名类同时定义了供调试/控制台使用的成员函数 `exec function Goto(String LevelName)`（第 3309 行），usagi 将其错误解析成对该成员函数的调用，于是报“参数 `LevelName` 应为 `string` 而非 `name`”。官方 STP 1407 同名类同样同时存在 `exec function Goto(String LevelName)` 与 state code 中的 `Goto('Begin');`，证明这是原版合法写法；不能为了迎合误报把 `'Begin'` 改成字符串或改名函数，否则有改变语义/标签解析风险。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/P2GameInfoSingle.uc:1566`：`exec function Goto(String LevelName)`；`:2828`：state code 中相同的 `Goto('Begin');`
  - `ref/v1407-kizoky/Postal2Game/Classes/P2GameInfoSingle.uc:3309`：同名 `exec function Goto(String LevelName)`
  - `decompiled_functions/Postal2Game/P2GameInfoSingle/Goto.uc:9`：v5100 中 `exec function Goto()` 存在；该函数体执行 `SendPlayerTo(GetPlayer(), LevelName);`，与 state 内标签跳转不同
  - `ref/v1407-stp/AIPack/Classes/BystanderController.uc:1669` 等其他类源码也大量使用 `Goto('Begin');` 作为 state 标签跳转（同类函数内无同名 `Goto` 成员函数）
- **处理及理由：** 保留 `Goto('Begin');` 原语句不变，在其上方增加一行解释注释及 `// usagi: ignore[C025]` 精确抑制该误报（已实测 ignore 注释生效且不引入新 warning）。修改后该文件 warning 数保持 154 不变。
- **修改后文本：**

```uc
4912: 	// `Goto('Begin')` is the built-in state-label jump; usagi resolves it to this class's exec Goto(String).
4913: 	// usagi: ignore[C025]
4914: 	Goto('Begin');
```

---

### [7] `P2GameInfoSingle.uc:4935:7` — `error[C025]`（state 内第二处 `Goto('Begin');`）

- **原始诊断：**

```text
error[C025]: argument `LevelName` of `Goto` is a `string`, not a `name` [type-mismatch]
    --> rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:4935:7
     |
4935 |     Goto('Begin');
     |          ^^^^^^^
     |
```

- **原始文本（第 4935 行上下文，`state RunningApocalypse` 的 `Begin:` 标签内）：**

```uc
	CheckToRevivePawns();
	CheckReviveTime=0;
	}
	// We need this updatted each second.
	CheckCatRain(SLEEP_TIME_INC);
	Goto('Begin');
}
```

- **诊断：** **usagi 语义分析误报，非真错误。** 与第 [6] 条相同：`state RunningApocalypse` 的 `Begin:` 标签跳转 `Goto('Begin')` 被 usagi 错配到本类调试函数 `exec function Goto(String LevelName)`，从而报类型不匹配。官方 STP 1407 同名类第 2851 行也有同一 state 的 `Goto('Begin');`，与第 1566 行的 `exec function Goto(String LevelName)` 并存；v5100 反编译 `Goto.uc` 也确认该成员函数独立存在。不能为消除误报而把 state 标签跳转换成字符串或重命名函数。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/P2GameInfoSingle.uc:1566`（成员函数声明）与 `:2851`（第二处 `Goto('Begin');`）
  - `ref/v1407-kizoky/Postal2Game/Classes/P2GameInfoSingle.uc:3309`（成员函数）与 state `RunningApocalypse` 的 `Begin:` 标签上下文
  - `decompiled_functions/Postal2Game/P2GameInfoSingle/Goto.uc:9`（v5100 成员函数 `Goto()`）
- **处理及理由：** 保留原语句，在其上方加说明注释与 `// usagi: ignore[C025]` 抑制误报。注意因第 [6] 条插入了 2 行注释，该处代码行号由原来的 4935 顺移到修改后的 4939；修改后该文件 warning 数仍为 154。
- **修改后文本：**

```uc
4937: 	// `Goto('Begin')` is the built-in state-label jump; usagi resolves it to this class's exec Goto(String).
4938: 	// usagi: ignore[C025]
4939: 	Goto('Begin');
```

---

### [8] `P2Player.uc:257:11` — `error[syntax]`（`var array<localized string>DeathHints1;`）

- **原始诊断：**

```text
error[syntax]: expected array_type, class_type, enum_declaration, or struct_declaration
   --> rebuild/Postal2Game/Classes/P2Player.uc:257:11
    |
257 | var array<localized string>DeathHints1;
    |           ^
    |
```

- **原始文本（第 257–271 行，共 15 个同类声明）：**

```uc
var array<localized string>DeathHints1;
var array<localized string>DeathHints2;
var array<localized string>DeathHints3;
var array<localized string>FireDeathHints1;
var array<localized string>POSTALHints1;
var array<localized string>POSTALHints2;
var array<localized string>POSTALHints3;
var array<localized string>ImpossibleHints;
var array<localized string>LudicrousHints1;		// xPatch: New hints for new difficulty
var array<localized string>LudicrousHints1Alt;
var array<localized string>LudicrousHints2;
var array<localized string>LudicrousHints3;
var array<localized string>LudicrousHints4;
var array<localized string>LudicrousHints5;
var array<localized string>LudicrousHints6;
```

- **诊断：** **usagi 语法解析局限，非真错误。** 官方 STP 1407 `P2Player.uc:229-232` 使用完全相同的 `var array<localized string>DeathHints1;` 等声明；v5100 反编译 `GetDeathHints.uc` 明确使用 `DeathHints1/2/3`、`FireDeathHints1`、`POSTALHints1-3`、`ImpossibleHints`、`LudicrousHints1-6` 等数组，其中也包含 `LudicrousHints1 = LudicrousHints1Alt;` 等逻辑。usagi 不能解析 `localized` 写在 `array<...>` 模板内部的写法，只接受 UE2 通行的 `var localized array<string> Name;` 形式；同仓库/同包已有大量这种规范写法（例如 `P2GameInfoSingle.uc:151-152,253` 的 `var localized array<String> HolidayDisplayName/HolidayDescription/DayNames;`、`Core/Classes/Locale.uc:105` 的 `var const localized array<string> EditableTimeFields;`）。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/P2Player.uc:229-232`：`var array<localized string>DeathHints1;` 等官方同写法
  - `decompiled_functions/Postal2Game/P2Player/GetDeathHints.uc:27,52,57,62,67,72,77,90,98,103,108,124,129,134`：v5100 中这些数组的实际使用
  - `ref/v1407-kizoky/Postal2Game/Classes/P2GameInfoSingle.uc:151,152,253`、`ref/v1407-kizoky/Core/Classes/Locale.uc:105`：同仓库规范 `localized array<string>` 用法
- **处理及理由：** 将 15 个声明的修饰符写法统一规范为 `var localized array<string><VarName>;`，保留全部变量名、原有注释和排列顺序。`localized` 修饰符仍修饰变量，元素类型仍为字符串数组，未改变类型或变量个数；同时解决第 258–271 行 14 个隐藏复发点，避免第一处修完后连续报语法错。
- **修改后文本：**

```uc
257: var localized array<string>DeathHints1;
258: var localized array<string>DeathHints2;
259: var localized array<string>DeathHints3;
260: var localized array<string>FireDeathHints1;
261: var localized array<string>POSTALHints1;
262: var localized array<string>POSTALHints2;
263: var localized array<string>POSTALHints3;
264: var localized array<string>ImpossibleHints;
265: var localized array<string>LudicrousHints1;		// xPatch: New hints for new difficulty
266: var localized array<string>LudicrousHints1Alt;
267: var localized array<string>LudicrousHints2;
268: var localized array<string>LudicrousHints3;
269: var localized array<string>LudicrousHints4;
270: var localized array<string>LudicrousHints5;
271: var localized array<string>LudicrousHints6;
```

---

### [9] `P2PowerupPickup.uc:797:10` — `error[C023]`（`Trigger(Other)` 类转型被误认作调用）

- **原始诊断：**

```text
error[C023]: call of `Trigger` leaves out the argument `EventInstigator` [missing-argument]
    --> rebuild/Postal2Game/Classes/P2PowerupPickup.uc:797:10
     |
797 |         trig = Trigger(Other);
     |                ^^^^^^^^^^^^^^
     |
```

- **原始文本（第 791–800 行节选）：**

```uc
function Touch( actor Other )
{
	local Inventory Copy;
	local Trigger trig;
	local P2GameInfoSingle checkg;

	trig = Trigger(Other);
```

- **诊断：** **usagi 语义符号解析误报，非真错误。** `Trigger(Other)` 在 UnrealScript 中是“把 `Other` 显式转型为 `Trigger` 类对象”的类转型表达式（结果赋给局部变量 `local Trigger trig;`，随后用于 `if(trig != None)` 及 `trig.IsA(Class'Trigger')` 之类的 Trigger 判断），不是调用 `Actor.Trigger(Actor Other, Pawn EventInstigator)` 事件/函数。由于本类 `P2PowerupPickup.uc:186` 同时定义了同名成员函数 `function Trigger( Actor Other, Pawn EventInstigator)`（`Engine/Classes/Actor.uc:828` 也有 `event Trigger(...)`），usagi 把类转型误解析为函数调用，因而报缺少第二个参数 `EventInstigator`。v5100 反编译 `Touch.uc` 保留了完全相同的 `trig = Trigger(Other);` 语句，官方 STP 1407 同名类第 726 行也一模一样，均证明原代码合法且是类转型语义。
- **证据路径：**
  - `decompiled_functions/Postal2Game/P2PowerupPickup/Touch.uc:13`：`trig = Trigger(Other);`（v5100 函数体保留该语句）
  - `ref/v1407-stp/Postal2Game/Classes/P2PowerupPickup.uc:186`：同名成员函数 `function Trigger( Actor Other, Pawn EventInstigator)`；`:726`：`trig = Trigger(Other);`（官方 STP 同样写法）
  - `ref/v1407-stp/Engine/Classes/Actor.uc:828`：`event Trigger( Actor Other, Pawn EventInstigator );`（说明 linter 误配的函数签名来源）
  - 副本 `rebuild/Postal2Game/Classes/P2PowerupPickup.uc:794`：`local Trigger trig;`（局部变量类型为 `Trigger`，证明右侧是转型表达式）
- **处理及理由：** 不改变合法类转型表达式（改成 `Trigger(Other)` 的其他写法、拆临时变量或去括号均无必要且可能影响类型推断/可读性），在语句上方加解释注释与 `// usagi: ignore[C023]` 精确抑制误报；已实测抑制生效，文件 warning 数保持 19 不变。
- **修改后文本：**

```uc
797: 		// `Trigger(Other)` is an UnrealScript class cast to Trigger, not a call to Actor.Trigger().
798: 		// usagi: ignore[C023]
799: 		trig = Trigger(Other);
```

---

### [10] `ProtestorInfo.uc:19:25` — `error[syntax]`（`var ()export editinline ...`）

- **原始诊断：**

```text
error[syntax]: expected var_size
  --> rebuild/Postal2Game/Classes/ProtestorInfo.uc:19:25
   |
19 | var ()export editinline array<Name> PawnTagList;    // List of tags of protestors who use this
   |                         ^
   |
```

- **原始文本（第 19 行及同类隐藏行第 27 行）：**

```uc
var ()export editinline array<Name> PawnTagList;	// List of tags of protestors who use this
var ()export editinline array<SoundStruct> Songs;	// different chants
```

- **诊断：** **usagi 语法解析局限，非真错误。** 问题是 `var ()` 与关键字 `export` 之间缺少空白：`var ()export editinline array<Name> PawnTagList;` 是 UE2 合法声明写法（官方 STP 1407 同名类第 19、27 行完全相同），v5100 反编译 `SetupInfo.uc` 使用 `PawnTagList.Length` 与 `PawnTagList[i]` 证明该属性在编译产物中存在。usagi 0.7.0 的 `var` 解析器在 `var ()` 之后要求空白再读 `export`，缺少空格时把后续 token 当错误类型并报 `expected var_size`；测试 `var () export editinline array<Name> PawnTagList;` 可正常解析。
- **证据路径：**
  - `ref/v1407-stp/Postal2Game/Classes/ProtestorInfo.uc:19`：`var ()export editinline array<Name> PawnTagList;`；`:27`：`var ()export editinline array<SoundStruct> Songs;`（官方 STP 同名类相同写法）
  - `decompiled_functions/Postal2Game/ProtestorInfo/SetupInfo.uc:21,24`：`PawnTagList.Length` 与 `PawnTagList[i]` 的 v5100 实际使用
- **处理及理由：** 在第 19 行 `var ()` 与 `export` 之间补一个空格，改为 `var () export editinline array<Name> PawnTagList;`；同步将第 27 行隐藏复发点 `Songs` 声明改为 `var () export editinline array<SoundStruct> Songs;`。仅 token 间空白变化，不改变修饰符、类型、变量名或注释。
- **修改后文本：**

```uc
19: var () export editinline array<Name> PawnTagList;	// List of tags of protestors who use this
27: var () export editinline array<SoundStruct> Songs;	// different chants
```

---

## 3. 复跑核验与声明

### 3.1 修复后复跑要点

- 使用第 1.3 节完全相同的命令重跑 `rebuild/Postal2Game/Classes`，原始输出保存为 `rebuild/lint_rebuild_after.txt`：
  - `error[...]` 行数：**0**
  - `warning[...]` 条数：**1798**
  - 总诊断数：1798（全部为 warning）
  - 136 个 `.uc` 中零诊断文件：**60**；有诊断文件：76
  - `project: 136 classes`；`classes that extend a class that isn't in the project: 83`
  - 所有原始 error 类别（`C003` 1、`C023` 1、`C025` 2、`syntax` 6）统计行均不再出现
- 9 个修改文件中，`LambController.uc`、`P2GameInfoSingle.uc`、`P2PowerupPickup.uc` 修复前后 warning 数不变；其余 6 个原 syntax 文件因终于被解析而产生 271 条 warning，已在第 1.1 节说明。
- 所有 136 个副本文件中 127 个与 `ref/v1407-kizoky/Postal2Game/Classes/` 对应文件字节完全一致；改动仅限上述 9 个 `.uc` 和本报告、两份 raw lint txt。`ref/`、`game/`、封存证据包与 unresolved register 均未修改。

### 3.2 结论与编译状态声明

- 第 3 步的 10 条 error 级 usagi 诊断已全部处置：1 条真错误（`LambController.uc` C003）按 v5100 行为修正；3 条 usagi 语义误报（`P2PowerupPickup.uc` C023 + `P2GameInfoSingle.uc` 两处 C025）保留合法 UE2 代码并用带解释的 usagi ignore 注释抑制；6 个文件的 syntax 诊断属 usagi 语法覆盖局限，采用最小等价合法语法规范化并同步处理所有隐藏复发点。
- 修复后 usagi lint **`error=0`**，但仍存在 **1798 条 warning** 与 83 个继承项目外类的类；`error=0` 仅表示 usagi 静态检查无 error 级告警，不代表源码已可被真实 UnrealScript 编译器编译通过。
- **编译状态：未编译。** 本报告未运行 `ucc`、`make`、`PostED` 或任何游戏二进制编译/构建流程，所有结论均来自 usagi lint 静态检查及只读证据核对。
