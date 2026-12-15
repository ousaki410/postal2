# POSTAL 2 重构试点第 2 步 — usagi lint 体检报告

**日期：** 2026-12-15  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `5567eaecd569b4ba2e400b3ba3b460bf7d53e965`  
**分支：** `rebuild/postal2game-pilot`  
**工具：** DarklightGames/usagi `v0.7.0`（GitHub Releases Linux x86_64 gnu）  
**编译状态：** **未编译**。本报告仅为 usagi lint 静态体检结果；lint 完成不等于可编译，未运行 `ucc`/`make`/`PostED`。

---

## 0. 开工核验

```text
$ git log -1 --format='%H %s'
5567eaecd569b4ba2e400b3ba3b460bf7d53e965 Add Postal2Game rebuild pilot report: compiler inventory

$ git branch --show-current
rebuild/postal2game-pilot
```

开工时 `HEAD` 为 `5567eae`，符合任务书；已切换到 `rebuild/postal2game-pilot` 分支，后续产出只进入该分支。

---

## 1. usagi 获取、校验与验活

### 1.1 获取信息

本次采用 **GitHub Releases 的 Linux 版**（未使用 `cargo install usagi-cli`）。

| 项目 | 实测值 |
|---|---|
| 来源 URL | `https://github.com/DarklightGames/usagi/releases/download/v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu.tar.gz` |
| Release tag / 版本 | `v0.7.0` / `usagi 0.7.0` |
| 下载文件大小 | `5,321,491` bytes |
| 发布方校验和（GitHub Release asset digest） | `sha256:5f6e1770437506960d3c81c188427909b6cd0d61c34d37ebf1d80db8e90d4339` |
| 本地 `sha256sum` 实测 | `5f6e1770437506960d3c81c188427909b6cd0d61c34d37ebf1d80db8e90d4339` |
| 校验结果 | 一致（`MATCH`）；校验后才运行 |
| 解压后二进制 | `/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi`（15,822,264 bytes；仅工具缓存，不提交到仓库） |

### 1.2 `usagi --version` 原始输出

```text
$ usagi --version
usagi 0.7.0
exit=0
```

### 1.3 `usagi lint --help` 原始输出

```text
$ usagi lint --help
Parse files and report lint problems

Usage: usagi lint [OPTIONS] [PATHS]...
       usagi lint <COMMAND>

Commands:
  rule  Explain a lint, or list every lint
  help  Print this message or the help of the given subcommand(s)

Arguments:
  [PATHS]...
          Files or directories to check. Directories are searched for `.uc` files. Defaults to the current directory

Options:
      --config <FILE>
          Use this configuration file instead of searching for one

      --include <GLOB>
          Only check files matching these globs (replaces the configured list)

      --no-config
          Don't read any configuration file

      --color <COLOR>
          When to use colour
          
          [default: auto]
          [possible values: auto, always, never]

      --exclude <GLOB>
          Skip files matching these globs (replaces the configured list)

  -j, --jobs <N>
          How many files to parse, objects to export, or UCC processes to run, at once. Default: half the logical CPUs

      --strict
          Treat problems that permissive parsing recovers from as errors

      --select <LINT>
          Lints to report (replaces the configured list). Each is `ALL`, a code or code prefix, a lint name or a category name

      --extend-select <LINT>
          Lints to report in addition to the selected ones

      --ignore <LINT>
          Lints not to report (added to the configured list)

      --format <FORMAT>
          How to print problems

          Possible values:
          - full:    Each problem with its source line
          - concise: One line per problem: `path:line:column: CODE message`
          - json:    A JSON array of problems
          - tsv:     Tab-separated: code, name, path, line, message
          - quiet:   Nothing; only statistics and the exit code
          
          [default: full]

      --statistics
          Print how many problems each lint found, and about the project's classes

      --no-project
          Don't index the project's classes, which lints that look at other classes and `--statistics` use

      --fix
          Apply safe fixes to the files

      --diff
          Print the changes that safe fixes would make, as a diff, without changing any file

      --unsafe-fixes
          With `--fix` or `--diff`, apply unsafe fixes too: those that may change what the code does, such as removing a function that nothing in the project uses

      --add-ignore[=<STYLE>]
          Suppress the reported problems by adding `// usagi: ignore[...]` comments above the lines they start on, naming lints by `name` (the default) or `code`

          Possible values:
          - name: `ignore[class-name-ends-in-digit]`
          - code: `ignore[N007]`

  -h, --help
          Print help (see a summary with '-h')
exit=0
```

---

---

## 2. 底座对账（补第 1 步跳过项）

### 2.1 三处类数

| 来源 | 路径 / 查询 | 实测类数 |
|---|---|---:|
| kizoky 底座 | `ref/v1407-kizoky/Postal2Game/Classes/*.uc` | **136** |
| decompiled | `decompiled/Postal2Game/*.uc` | **135** |
| 数据库 | `database/postal2_reverse.sqlite3`，`packages.internal_package_name='Postal2Game'`（`package_id=postal2__Postal2Game__system`，`source_set_id=1`）连接的 `classes` 行数 | **136** |

补充：`ref/v1407-kizoky/Postal2Game/Classes/` 目录内共有 138 个条目，其中 2 个非 `.uc` 条目为 `Postal2Game.upkg`、`vssver.scc`；按 `*.uc` 计为 136。

### 2.2 三处差集类名

| 差集方向 | 数量 | 类名名单 |
|---|---:|---|
| kizoky − decompiled | 1 | `HolidaySpawnerBase` |
| decompiled − kizoky | 0 | （无） |
| kizoky − 数据库 | 0 | （无） |
| 数据库 − kizoky | 0 | （无） |
| 数据库 − decompiled | 1 | `HolidaySpawnerBase` |
| decompiled − 数据库 | 0 | （无） |

即：kizoky 与数据库的 136 个类名完全一致；decompiled 是 kizoky 的子集，唯一缺少 `HolidaySpawnerBase`。

### 2.3 两套源码统计

扫描方式：读取全部 `.uc` 文件并解码后统计（其中 `P2HUD.uc` 为 UTF-16BE BOM，已按 UTF-16BE 解码后计入）；`__NFUN_` 按字面量计数；`goto` 按词边界、大小写不敏感匹配（排除 `GotoState` 等含 `goto` 子串的标识符）。

| 源码集 | 文件数 | `__NFUN_` 出现次数 | 含 `__NFUN_` 的文件数 | 含 `goto` 的文件数 | `goto` 总出现次数 |
|---|---:|---:|---:|---:|---:|
| kizoky | 136 | 0 | 0 | 11 | 108 |
| decompiled | 135 | 0 | 0 | 0 | 0 |

说明：在任务书指定的 `decompiled/Postal2Game/*.uc` 范围内实测 `__NFUN_` 与 `goto` 均为 0；该目录文件为类级骨架（可见 `function ();`、空函数体等），并非包含完整函数体/`__NFUN_` 函数文本的目录。以上均为指定路径的实测结果。

---

## 3. lint 体检

### 3.1 运行命令与原始输出文件

未创建任何 usagi 配置文件或包结构，直接使用 `--no-config` 并传入包含 `.uc` 的目录；未修改任何 `.uc` 源文件。

```bash
USAGI=/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi

# kizoky：退出码 1
"$USAGI" lint --no-config --color never --statistics \
  ref/v1407-kizoky/Postal2Game/Classes \
  > rebuild/lint_kizoky.txt 2>&1

# decompiled：退出码 1
"$USAGI" lint --no-config --color never --statistics \
  decompiled/Postal2Game \
  > rebuild/lint_decompiled.txt 2>&1
```

| 原始输出文件 | 大小 | 行数 | SHA-256 | 退出码 |
|---|---:|---:|---|---:|
| `rebuild/lint_kizoky.txt` | 515,292 bytes | 12,474 | `d2fb5f2ff840e5a7ca559d1dcd86c4388ab06633bc1ea12703b5da96eda226a9` | 1 |
| `rebuild/lint_decompiled.txt` | 14,985 bytes | 563 | `43b57c403034d503282af7be86e33916addf88bad1a7f9831c9fa3f99d4e6841` | 1 |

### 3.2 kizoky 底座（136 个 `.uc`）

- **退出码：** `1`
- **报错/问题总数：** **1537** 条（`error` 10 条 + `warning` 1527 条）
- **文件覆盖：** 136 个 `.uc` 中，有任意 lint 诊断的文件 76 个；**零诊断文件 60 个**；含 `error` 级诊断的文件 9 个（无 `error` 级诊断的文件 127 个）
- **usagi project 统计：** `project: 130 classes`；`classes that extend a class that isn't in the project: 80`

按类型归类计数与每类一个代表例（代表例路径均相对 `ref/v1407-kizoky/Postal2Game/Classes/`；原文为该文件对应行实际文本）：

| 类型（severity code / lint name） | 数量 | 代表例（文件:行:原文） |
|---|---:|---|
| `error C003` defaultproperties-name-literal | 1 | `LambController.uc:2936: MyOldState='Thinking'` |
| `error C023` missing-argument | 1 | `P2PowerupPickup.uc:797: trig = Trigger(Other);` |
| `error C025` type-mismatch | 2 | `P2GameInfoSingle.uc:4912: Goto('Begin');` |
| `error syntax` syntax-error | 6 | `ChamelHead.uc:257: {` |
| `warning D001` continued-trailing-comment | 128 | `AnimalPawn.uc:12: var bool bDangerous;  // If the animal is capable of harming people in this` |
| `warning N001` const-name-case | 51 | `P2GameInfoSingle.uc:71: const InfoSeqPath    = "Postal2Game.P2GameInfoSingle InfoSeqTime"; // ini path` |
| `warning N002` function-name-case | 20 | `AnimalController.uc:213: function damageAttitudeTo(pawn Other, float Damage)` |
| `warning N003` enum-name-prefix | 2 | `DayBase.uc:19: enum GuyTypeEnum` |
| `warning N004` bool-name-prefix | 21 | `DoorMover.uc:10: var() bool  LockedFront;  // True if the door is locked from the front.` |
| `warning N006` identifier-case-mismatch | 526 | `ATMTrigger.uc:51: ADanger = spawn(DangerMarker,,,HitLocation);` |
| `warning P001` actor-iterator-in-per-frame-function | 1 | `P2HUD.uc:1421: ForEach AllActors(class'Emitter', checkem)` |
| `warning R001` empty-statement | 2 | `P2GameInfoSingle.uc:2300: };` |
| `warning R002` redundant-parentheses | 202 | `AnimalPawn.uc:819: bAlreadyDead = (Health <= 0);` |
| `warning R004` redundant-default-value | 26 | `AnimalPawn.uc:1064: bCannotTrain=false` |
| `warning R005` empty-defaultproperties | 20 | `ACTION_ShowSubtitle.uc:20: defaultproperties` |
| `warning R007` duplicate-replication-condition | 1 | `P2Weapon.uc:351: replication` |
| `warning R009` unused-local | 228 | `AnimalController.uc:215: local vector dir;` |
| `warning R010` local-set-but-never-used | 37 | `DoorBoard.uc:12: local float speed;` |
| `warning R012` redundant-self | 7 | `P2MoCapPawn.uc:4416: if (!self.IsA('xMpPawn'))` |
| `warning R013` redundant-return | 3 | `P2HUD.uc:1306: Return;` |
| `warning R014` redundant-case-before-default | 5 | `P2MoCapPawn.uc:4005: case WEAPONHOLDSTYLE_None:` |
| `warning R017` redundant-default-return | 47 | `AnimalController.uc:191: return false;` |
| `warning R018` empty-function-body | 167 | `AnimalController.uc:206: {` |
| `warning S004` identical-operands | 1 | `P2Pawn.uc:1658: if(TakesShotgunHeadShot == 0.0` |
| `warning S005` constant-condition | 2 | `P2HUD.uc:1854: if(false)` |
| `warning S006` unreachable-code | 1 | `PersonController.uc:1865: if(FastTrace(usepoint, MyPawn.Location))` |
| `warning S008` switch-case-fallthrough | 2 | `P2MoCapPawn.uc:3349: case WEAPONHOLDSTYLE_Dual:` |
| `warning S010` duplicate-default-property | 1 | `P2MoCapPawn.uc:6474: SurfaceTypeTensions[5]=(SurfaceType=EST_Water,GroundSpeedMult=0.8,GroundFriction=13.0)` |
| `warning S015` shadowed-variable | 15 | `DayBase.uc:318: function int FindErrand(String UniqueName)` |
| `warning S016` missing-return | 11 | `DoorMover.uc:513: function bool TryDoorThisSide(bool LockedThisSide, out byte LockedOtherSide, bool BackSide,` |

kizoky 的 6 个 `error[syntax]` 明细：

- `ChamelHead.uc:257` — `expected array_access, member_access, call, monadic_post_verb, or dyadic_verb`；原文：`{`
- `Chameleon.uc:552` — `expected unqualified_identifier, numeric_literal, literal, class_type, default_access, static_access, global_call, monadic_pre_verb, parenthetical_expression, or new`；原文：`{`
- `GameState.uc:528` — `expected var_size`；原文：`var travel name VarName;  // Name of dynamic game variable`
- `P2GameInfo.uc:153` — `expected struct_modifier`；原文：`struct MatSwap{`
- `P2Player.uc:257` — `expected array_type, class_type, enum_declaration, or struct_declaration`；原文：`var array<localized string>DeathHints1;`
- `ProtestorInfo.uc:19` — `expected var_size`；原文：`var ()export editinline array<Name> PawnTagList; // List of tags of protestors who use this`

原始输出摘录（`rebuild/lint_kizoky.txt` 末尾统计；完整内容见原始 txt）：

```text
C003   defaultproperties-name-literal                  1 problems in      1 files
C023   missing-argument                                1 problems in      1 files
C025   type-mismatch                                   2 problems in      1 files
D001   continued-trailing-comment                    128 problems in     31 files
N001   const-name-case                                51 problems in      5 files
N002   function-name-case                             20 problems in      8 files
N003   enum-name-prefix                                2 problems in      2 files
N004   bool-name-prefix                               21 problems in      7 files
N006   identifier-case-mismatch                      526 problems in     31 files
P001   actor-iterator-in-per-frame-function            1 problems in      1 files
R001   empty-statement                                 2 problems in      2 files
R002   redundant-parentheses                         202 problems in     23 files
R004   redundant-default-value                        26 problems in     11 files
R005   empty-defaultproperties                        20 problems in     20 files
R007   duplicate-replication-condition                 1 problems in      1 files
R009   unused-local                                  228 problems in     26 files
R010   local-set-but-never-used                       37 problems in     14 files
R012   redundant-self                                  7 problems in      4 files
R013   redundant-return                                3 problems in      2 files
R014   redundant-case-before-default                   5 problems in      1 files
R017   redundant-default-return                       47 problems in     13 files
R018   empty-function-body                           167 problems in     21 files
S004   identical-operands                              1 problems in      1 files
S005   constant-condition                              2 problems in      2 files
S006   unreachable-code                                1 problems in      1 files
S008   switch-case-fallthrough                         2 problems in      1 files
S010   duplicate-default-property                      1 problems in      1 files
S015   shadowed-variable                              15 problems in      6 files
S016   missing-return                                 11 problems in      6 files
syntax syntax-error                                    6 problems in      6 files
project: 130 classes
  classes that extend a class that isn't in the project: 80
```

### 3.3 decompiled（135 个 `.uc`）

- **退出码：** `1`
- **报错/问题总数：** **77** 条（全部为 `error`；`warning` 0 条）
- **文件覆盖：** 135 个 `.uc` 中，有诊断文件 77 个；**零诊断文件 58 个**（亦即无 `error` 级诊断文件 58 个）
- **usagi project 统计：** `project: 58 classes`；`classes that extend a class that isn't in the project: 40`

按类型归类计数与代表例（路径相对 `decompiled/Postal2Game/`）：

| 类型（severity code / lint name） | 数量 | 代表例（文件:行:原文） |
|---|---:|---|
| `error syntax` syntax-error | 77 | `ACTION_ShortCircuitScanner.uc:6: function ();`（`expected type_, function_modifier_type, function_type, or function_name`） |

77 条 `error[syntax]` 的内部消息分组（均属 `error syntax`）：

| 数量 | usagi 消息 | 代表例（文件:行:原文） |
|---:|---|---|
| 46 | `expected type_, function_modifier_type, function_type, or function_name` | `ACTION_ShortCircuitScanner.uc:6: function ();` |
| 22 | `expected program` | `BloodImpactHeadShot.uc:1: Couldn't acquire array type for property tag 'Emitters' in Class'Postal2Game.BloodImpactHeadShot'.` |
| 5 | `expected type_` | `BoltonDef.uc:4: var array<@NULL> Boltons;` |
| 4 | `expected var_modifier, var_category, or type_` | `MapPoint.uc:4: var @NULL pos;` |

原始输出摘录（`rebuild/lint_decompiled.txt` 开头与末尾统计；完整内容见原始 txt）：

```text
error[syntax]: expected type_, function_modifier_type, function_type, or function_name
 --> decompiled/Postal2Game/ACTION_ShortCircuitScanner.uc:6:10
  |
6 | function ();
  |          ^
  |
```

```text
syntax syntax-error                                   77 problems in     77 files
project: 58 classes
  classes that extend a class that isn't in the project: 40
```

---

## 4. 结论与下一步建议

### 4.1 哪套底座更接近可编译（依据实测报错数）

**按 error 级报错与语法错误规模：`ref/v1407-kizoky/Postal2Game/Classes` 底座（136 类）更接近可编译；`decompiled/Postal2Game`（135 类）不适合直接作为编译底座。**

- **kizoky（136 文件，与数据库 136 类完全一致）：** 退出码 `1`；总问题 `1537` 条，其中 `error` 仅 `10` 条（`syntax` 6 条在 6 个文件，另有 C003 1、C023 1、C025 2），`warning` 1527 条；零诊断文件 60 个，无 error 级诊断文件 127 个。大部分总数来自可编译性之外或次要的风格/冗余 lint（N006 526、R009 228、R002 202、R018 167、D001 128 等）。
- **decompiled（135 文件，缺少 `HolidaySpawnerBase`）：** 退出码 `1`；总问题 `77` 条且**全部为 `error` 级语法错误**，分布在 77 个文件（77/135 文件），零诊断文件 58 个；另外该目录为类级骨架内容，不完整。虽然问题总数 77 小于 1537，但语法错误文件数与 syntax 错误数远高于 kizoky（77 vs 6），且缺少 `HolidaySpawnerBase`。

**主要卡点：**
- kizoky：6 个语法错误主要是 UE2 旧语法/特殊声明（`var travel name`、`var ()export editinline array<Name>`、`var array<localized string>`、`struct` 声明位置、`{` 处解析失败），以及 4 条非语法 error（C003 名字字面量、C023 缺参数、C025 类型不匹配）。这些是优先需要人工确认的编译阻塞候选；其余绝大多数是 warning 级 lint。
- decompiled：全部 77 条都是解析阶段 `error[syntax]`（46 条 `function ();`、22 条 `expected program`、5 条 `var array<@NULL>` 类、4 条 `var @NULL` 类），无法解析出完整类集合。

**声明：未编译。** 本报告的所有数字均来自 `usagi lint` 静态体检，不能替代真实 `ucc` 编译。

### 4.2 下一步建议（仅建议，不执行）

1. 若要做真实编译验证：等待用户批准并获取可用的 Windows `ucc.exe` + Wine（或 PostED）工具链；本试点未下载、未安装、未运行编译工具。
2. 若先做源码清理：以 kizoky 的 136 类为主底座，优先核实并处理 6 个 syntax 文件和 4 条 error 级诊断（C003/C023/C025）；warning 类报错中可优先批量清理高频 N006/R009/R002/R018/D001，但不要把 warning 与真实编译错误混为一谈。
3. 不建议直接把 `decompiled/Postal2Game` 当作编译底座（缺 1 个类、77 个文件语法错误、类级骨架不完整）；如要利用函数级反编译资料，需要另行界定范围和工具链。
4. 以上均需用户拍板后执行；本试点到此为止，未逐个修改任何 `.uc` 文件。
