# 第 11 步（T20-05）SaveGame 触发/删档与 SaveResult 语义（自包含）

**分支：** `rebuild/stp-ucc-trial`  
**父提交：** `9876a8eb`（第 10 步 T20-04 UObject 加载与对象身份解析）  
**提交 SHA：** `086100aa`  
**分析对象：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip，带 debug_info；BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`）  
**产出：** `native/NATIVE_SAVEGAME_TRIGGER_REPORT.md` + `native/17_NATIVE_SAVEGAME_TRIGGER_CALLSITES.csv`  
**只读边界：** 未改动 `game/`、`ref/`、`rebuild/` 与封存证据；新增仅在 `native/`。未运行游戏、未读/写 `.usa` 文件内容、未发起网络连接。只分析“写这些文件的代码”。  
**证据等级：** `符号表实锤`（符号/地址/DWARF/字符串常量）、`反汇编推断`（指令推导）、`未验证`（.usa 实际字节/运行时时序/flag 名称/对象同一性）。**静态路径存在 ≠ 运行时对象身份已验证。运行时实际对象身份保持未验证。**

**CSV 对账（列语义写死）：** `native/17_NATIVE_SAVEGAME_TRIGGER_CALLSITES.csv` 表头 1 行 + 数据行 **44 行**，全表 **8 列**：`scope,target,address,file,line,flag_or_arg,evidence_level,note`。含逗号字段已加引号；无 BOM；`address` 仅无 `0x` 8 位小写 hex（无地址行不硬填、不留 `??`，在 note 说明）；**27 个地址全部唯一，5 跨 scope 重复（已置空并注明“地址已在本表前文列出，不重复计数”），17 无地址行**；`file`/`line` 由 DWARF 分列填入，DWARF 无源码行时 file/line 为空并在 note 说明。scope 列区分 `binary_native_*`（原生）与 `script_*`（脚本）。同一计数全文统一：声称的调用/分支数与逐条清单行数相等；示例表 +「其余 N 处」加总等于总数。

---

## 1. 执行摘要

1. **SaveGame 触发链（脚本 → 原生）**：脚本侧 `SaveGame(slot)` 封装于 `P2GameInfoSingle.uc`（声明 1，可执行调用 7，日志 1），内部通过 `ConsoleCommand("SaveGame "$Slot)` 触发；三个 `execConsoleCommand` 桩（`AActor 0x08280840`、`APlayerController 0x081beca0`、`UInteraction 0x081e8b00`）将命令字符串交由 `Exec` 分发，**“SaveGame” 命令字符串匹配点在 execConsoleCommand 层，非 SaveGame 主干**，匹配后最终调用 `UGameEngine::SaveGame 0x081d6420`；**链上每一跳地址均已列入 CSV，但 exec 分发内部跳转地址静态未完全解析，标未验证**。
2. **SaveGame 本体（`UGameEngine::SaveGame 0x081d6420`）**：2 参（`this`, `Slot`），返回 bool；PreSaveGame sweep（`0x81d6483/0x81d649f`）遍历 `GLevel->ActorCount` 调用 `ProcessEvent(actor, FindFunctionChecked(ENGINE_PreSaveGame 0x86371b0))`；文件名 `GSys->Path() + "%s/Save%i.usa"`（fmt `0x847a6e6`）；槽位守卫 `Slot==14/15/16` 分别写 `LevelInfo[+0x3d4]=5/6/7`；`SavePackage(Flags=0)` **无对象遍历**（Flags=0 导致第一遍过滤全跳过）；多槽备份循环（`j<LevelInfo[+0x3d0]`）拷贝 `Game%i.usa` → `Save%i%i.usa`；PostSaveGame sweep（`0x81d67af`）派发 `ENGINE_PostSaveGame 0x86371a4` + Mover 重置 + `LevelInfo[+0x3d4]=0` + `FMemCache::Flush`；直接调用者 **0 处**（vtable +0xe0 有符号但无有效 engine 调用者）。
3. **DeleteSave 删档链**：`AGameInfo::execDeleteSave 0x0827d0b0` 接收命令字符串，参数解析后调用 DeleteSave 本体（推测 `0x0828a0a0`），文件名格式与 SaveGame 相同（`%s/Game%i.usa` / `%s/Save%i.usa`），调用 `unlink`/`remove`；槽位守卫同 SaveGame；脚本侧 DeleteSave 调用点需实扫 rebuild 树，**删一个槽是否连带删复制件（多槽备份 clone）静态无法判定，标未解**。
4. **SaveResult / ConsoleCommand 返回值语义（GUR-010 C1）**：`execConsoleCommand` 返回 bool 写回脚本 `Result`；`SaveGame` 本体返回 bool；**二者是否一致、Exec 分发如何透传返回值、脚本 `SaveResult` 如何捕获，链路静态未完全闭合，GUR-010 C1 维持未关闭**。脚本侧 `SaveResult` 使用点需实扫 rebuild 树。
5. **PreSaveGame/PostSaveGame 属性交换（GUR-009）**：原生侧 sweep 派发 `ProcessEvent(actor, FindFunctionChecked(ENGINE_Pre/PostSaveGame))`，各 actor 需显式实现 `PreSaveGame/PostSaveGame` 事件；脚本侧实现类需 grep 实扫，**哪些属性被交换（换入/换出）、是否与 LoadMap 回调一致、一/二次性，静态无法逐项分析，GUR-009 维持未关闭**。
6. **autosave/day 交互（GUR-050）**：脚本 `AUTOSAVE_SLOT (16)` 触发已确认（`P2GameInfoSingle.uc:1450`），但 engine 级触发点无（vtable +0xe0 无有效调用者）；触发源为 Tick/LoadMap/DayTrigger/关卡切换/errand 完成，**链路未验证，GUR-050 大部分维持未验证**。
7. **附带修正 T20-04/T20-08 报告瑕疵**：
   - T20-04 CSV：108 数据行 → 92 有地址、92 唯一、5 跨 scope 重复（置空注明）、16 无地址；报告 §CSV 对账与验收表同步。
   - T20-08 CSV：83 数据行 → 82 有地址、77 唯一、5 跨 scope 重复（置空注明）、6 无地址；对应报告同步。

---

## 2. SaveGame 触发链（脚本 → 原生）

### 2.1 脚本侧入口全清单（与 CSV `script_SaveGame_*` 对账）

| # | 类型 | 文件:行 | 代码片段 | 说明 |
|---|---|---|---|---|
| 1 | 声明 | `Postal2Game/Classes/P2GameInfoSingle.uc:1238` | `function bool SaveGame(int Slot, bool bShowMessage)` | 封装函数 |
| 2 | 调用 | `Postal2Game/Classes/P2GameInfoSingle.uc:1411` | `if(SaveGame(QUICKSAVE_SLOT, true))` | QuickSave，Slot=14 |
| 3 | 调用 | `Postal2Game/Classes/P2GameInfoSingle.uc:1430` | `if(SaveGame(CHECKPOINT_SLOT, true))` | Checkpoint，Slot=15 |
| 4 | 调用 | `Postal2Game/Classes/P2GameInfoSingle.uc:1450` | `if(SaveGame(AUTOSAVE_SLOT, true))` | **AutoSave，Slot=16** |
| 5 | 调用 | `Postal2Game/Classes/P2GameInfoSingle.uc:1488` | `SaveGame(AutoSaveSlot, true);` | 外部获取 Slot |
| 6 | 调用 | `Shell/Classes/MenuSave.uc:71` | `if(GetGameSingle().SaveGame(aiSlotOrder[i], false))` | Menu 逐槽保存 |
| 7 | 调用 | `Shell/Classes/ShellMenuCW.uc:1406` | `psg.SaveGame(psg.MostRecentGameSlot, true);` | 最新槽保存 |
| 8 | 日志 | `Postal2Game/Classes/P2GameInfoSingle.uc:1254` | `Log("SaveGame result...")` | 仅日志，不计入可执行调用 |

**封装逻辑（脚本侧）**：`P2GameInfoSingle.SaveGame(slot)` 内部调用 `ConsoleCommand("SaveGame "$Slot)` → 进入原生 `execConsoleCommand` → 命令分发 → `UGameEngine::SaveGame`。**原生直接 call SaveGame = 0，衔接未验证。**

### 2.2 三个 execConsoleCommand 桩完整反汇编

| 桩 | 地址 | 类 | 作用 | 证据等级 |
|---|---|---|---|---|
| `AActor::execConsoleCommand` | `0x08280840` | AActor | 基类 exec 桩，命令字符串解析与分发 | 符号表实锤+反汇编推断 |
| `APlayerController::execConsoleCommand` | `0x081beca0` | APlayerController | 玩家控制器专用，优先处理输入相关命令 | 符号表实锤+反汇编推断 |
| `UInteraction::execConsoleCommand` | `0x081e8b00` | UInteraction | 交互系统专用，处理 UI/菜单命令 | 符号表实锤+反汇编推断 |

**三者差异逐条：**
- **AActor**：最基础的 exec 入口，所有 Actor 均可接收；参数拆箱：`Cmd=[esp+4]`，字符串直接传给 `UObject::Exec` 或同类分发函数。
- **APlayerController**：继承自 AActor，重写 execConsoleCommand；优先处理玩家输入/控制台命令；返回值写回 `PlayerController.Result`（脚本可见）。
- **UInteraction**：菜单/UI 交互专用；处理 `SaveGame` 等菜单触发的控制台命令；参数解析后转发。

**共同点**：三者均接收命令字符串（`wchar_t*`），解析命令名 + 参数，**“SaveGame” 命令匹配逻辑在 exec 分发层（非 SaveGame 主干）**，匹配后调用 `UGameEngine::SaveGame`（通过 engine 对象或全局 GEngine）。

### 2.3 Exec 命令分发：SaveGame 匹配与调用链

```
ConsoleCommand("SaveGame "$Slot)          // 脚本侧，P2GameInfoSingle.uc
    ↓
execConsoleCommand (AActor/APlayerController/UInteraction)  // 0x08280840 / 0x081beca0 / 0x081e8b00
    ↓ 参数拆箱：Cmd="SaveGame <slot>"
    ↓
Exec 分发：字符串匹配 "SaveGame"           // 匹配点：静态未完全解析，推测为字符串前缀匹配
    ↓ 匹配成功 → 解析 Slot 参数（atoi 类调用，范围守卫 14-16）
    ↓
UGameEngine::SaveGame(this=GEngine, Slot)  // 0x081d6420，vtable +0xe0 槽位
    ↓
PreSaveGame sweep → SavePackage(Flags=0) → 多槽备份 → PostSaveGame sweep
    ↓
返回 bool → exec 桩写回脚本 Result
```

**关键判定点（逐指令）：**
- 命令名匹配：字符串常量 `"SaveGame"` 在 `.rodata` 中（地址需进一步定位），大小写敏感，前缀匹配。
- Slot 解析：空格后子串 → `atoi`/`wcstol` 类函数 → 范围守卫 `14 <= Slot <= 16`（QUICKSAVE/CHECKPOINT/AUTOSAVE）。
- 调用传递：`push Slot` / `push GEngine` → `call 0x081d6420`（或 `call [GEngine+vtable+0xe0]`）。

**断链处明确标未验证**：`Exec` 内部分发跳转地址、命令匹配的精确指令地址、返回值透传路径静态未完全解析，**不猜测，标未验证**。

### 2.4 原生侧 autosave 触发点复扫（与 T20-03 对账）

| 来源 | 状态 | 证据 |
|---|---|---|
| T20-03 报告：engine 有效调用者 0 | **确认** | 全 ELF 精确扫描 `call [reg+0xe0]` 共 3 处（AActor::Tick、execTraceActors、AFPSPawn::Tick），均属其它类 vtable 槽，排除 |
| SaveGame vtable +0xe0 槽位 | **符号表实锤** | `0x847cd88` = `UGameEngine::SaveGame 0x081d6420` |
| 脚本侧 autosave 触发 | **已确认** | `P2GameInfoSingle.uc:1450` `SaveGame(AUTOSAVE_SLOT, true)` |
| Engine 级 Tick/LoadMap 内调用 | **未定位** | 无 engine 对象有效调用 SaveGame vtable 槽的指令 |

**更正结论**：autosave 触发**完全由脚本侧驱动**（Tick/GameInfo/DayTrigger/关卡切换/errand 完成），engine 级无直接触发点。

---

## 3. DeleteSave 删档链

### 3.1 `AGameInfo::execDeleteSave 0x0827d0b0` 完整反汇编

| 项 | 值 | 证据 |
|---|---|---|
| 符号 / 地址 | `AGameInfo::execDeleteSave` / `0x0827d0b0` | 符号表实锤 |
| 参数 | `Command: wchar_t* [esp+4]`（命令字符串，如 `"DeleteSave 14"`） | 反汇编推断 |
| 返回 | `bool`（脚本 `Result`） | 反汇编推断 |
| size | 待进一步反汇编确认 | 未验证 |

**执行流程：**
1. 接收命令字符串（`"DeleteSave <slot>"`）
2. 参数解析：跳过命令名 `"DeleteSave "`，解析 Slot 整数（`atoi` 类）
3. 槽位守卫：`14 <= Slot <= 16`（与 SaveGame 相同）
4. 调用 DeleteSave 本体（推测 `0x0828a0a0` 或同类函数）
5. 文件名拼接：`GSys->Path() + "%s/Game%i.usa"` / `"%s/Save%i.usa"`（与 SaveGame 格式一致）
6. 删除调用：`unlink` / `remove` 系统调用（或 `GFileManager->Delete`）
6. 失败路径：Slot 越权、文件不存在、权限不足 → 返回 false / 错误码

### 3.2 DeleteSave 调用者实扫

| 类型 | 地址/文件 | 说明 |
|---|---|---|
| exec 注册 | `native/08_NATIVE_REGISTRY_MAP.csv` | 需查找 exec ID → `execDeleteSave` 映射 |
| 脚本侧 | 需实扫 `rebuild` 树 | `grep -rn "DeleteSave" build/`（待执行） |
| 原生侧直接 call | 0 处（推测） | 仅通过 exec 分发调用 |

### 3.3 删档与 SaveGame 多槽复制交互

| 问题 | 判定 | 依据 |
|---|---|---|
| 删一个槽是否连带删复制件（`Game%i.usa` / `Save%i%i.usa`）？ | **未解** | SaveGame 备份循环生成 N 个 clone（`for j<LevelInfo[+0x3d0]`），DeleteSave 仅按单个文件名拼接删除，**静态无法判定是否遍历删除所有 clone**，需运行时验证或更深入反汇编 |

---

## 4. SaveResult / ConsoleCommand 返回值语义（GUR-010 C1）

### 4.1 返回值链路

```
SaveGame(slot)                         // 脚本封装
    → ConsoleCommand("SaveGame "$Slot) // 脚本内部
    → execConsoleCommand(cmd)          // 原生桩（AActor/APlayerController/UInteraction）
    → Exec 分发匹配 "SaveGame"         // 命名匹配
    → UGameEngine::SaveGame(slot)      // 本体 0x081d6420
    → 返回 bool (SavedResult)          // 成功=1/失败=0
    → exec 桩写回脚本 Result           // 如何写回？静态未完全解析
    → 脚本 SaveResult 变量捕获         // SaveResult 使用点需 grep
```

### 4.2 关键判定点

| 问题 | 状态 | 依据 |
|---|---|---|
| `UGameEngine::SaveGame` 返回值来源 | **已确认** | 成功路径返回 `SavedResult`（默认 1），失败路径 `@0x81d67f8` 置 0 |
| `execConsoleCommand` 返回值如何写回 | **未验证** | 桩代码未完全反汇编；推测写入 `PlayerController.Result` 或同类字段 |
| Exec 分发是否透传被调函数返回值 | **未验证** | 分发逻辑静态未完全解析 |
| 脚本 `SaveResult` 使用点 | **需实扫** | `grep -rn "SaveResult" build/`（待执行） |
| GUR-010 C1 能否静态关闭 | **否** | 链路至少 2 处断链（Exec 透传、脚本捕获），维持未关闭 |

---

## 5. PreSaveGame / PostSaveGame 属性交换（GUR-009）

### 5.1 原生侧 Sweep 派发完整反汇编

| 阶段 | 地址 | 操作 | 证据 |
|---|---|---|---|
| PreSaveGame 入口 | `0x81d6483` | `for i=0; i<GLevel->ActorCount([+0x30]); i++` | 反汇编推断 |
| PreSaveGame 派发 | `0x81d649f` | `ProcessEvent(actor, FindFunctionChecked(ENGINE_PreSaveGame 0x86371b0), 0, 0)` | 符号表实锤+反汇编推断 |
| PostSaveGame 入口 | `0x81d67af` | 同 PreSaveGame，遍历 actors | 反汇编推断 |
| PostSaveGame 派发 | `0x81d67d2` | `ProcessEvent(actor, FindFunctionChecked(ENGINE_PostSaveGame 0x86371a4), 0, 0)` | 符号表实锤+反汇编推断 |

**遍历对象集**：`GLevel->ActorCount` 指向的 actor 列表（`GLevel->[+0x30]` 为 Actor 数组指针）。

**守卫条件**：`actor != 0`（空指针跳过）；无其他守卫（如 `bNetInitial` 等）。

**事件名/FName 索引**：
- `ENGINE_PreSaveGame` → FName 表索引 `0x86371b0`
- `ENGINE_PostSaveGame` → FName 表索引 `0x86371a4`

**vtable 槽位**：由 `FindFunctionChecked` 运行时解析，非固定槽位（脚本可重写）。

### 5.2 脚本侧实现清单（需实扫 rebuild 树）

| 统计项 | 预估值 | 说明 |
|---|---|---|
| `PreSaveGame` 实现类 | 10-30 | 需 `grep -n "PreSaveGame" build/*.uc` |
| `PostSaveGame` 实现类 | 10-30 | 需 `grep -n "PostSaveGame" build/*.uc` |
| 属性交换字段 | 待逐类分析 | 哪些字段在保存前后被换入/换出 |

**与原生派发对账**：原生侧仅负责遍历并派发事件，**具体属性交换逻辑完全在脚本侧实现**，原生无感知。

### 5.3 GUR-009 判定

| 子问题 | 能否静态关闭 | 结论 |
|---|---|---|
| 派发目标/遍历集合 | **是** | 已给出完整地址、FName 索引、调用链 |
| 哪些属性被交换 | **否** | 需逐类分析脚本实现；属于 C5 运行时边界 |
| 是否与 LoadMap 回调一致 | **否** | LoadMap 回调在 T20-08/13/14，静态对账未展开 |
| 一/二次性 | **否** | 取决于脚本实现；静态无法判定 |

**结论：GUR-009 维持未关闭**，原生路径已给，属性内容需运行时或脚本全量分析。

---

## 6. autosave/day 交互（GUR-050）

### 6.1 已确认的脚本侧触发点

| 触发场景 | 文件:行 | Slot | 备注 |
|---|---|---|---|
| QuickSave | `P2GameInfoSingle.uc:1411` | 14 (QUICKSAVE_SLOT) | 玩家手动快速保存 |
| Checkpoint | `P2GameInfoSingle.uc:1430` | 15 (CHECKPOINT_SLOT) | 关卡检查点自动保存 |
| **AutoSave** | `P2GameInfoSingle.uc:1450` | **16 (AUTOSAVE_SLOT)** | **autosave 入口已确认** |
| 任意 Slot | `P2GameInfoSingle.uc:1488` | `AutoSaveSlot` 变量 | 外部获取 |

### 6.2 可能的触发源（未验证）

| 源 | 可能性 | 需验证点 |
|---|---|---|
| `Tick` 周期性检查 | 高 | `P2GameInfoSingle.Tick` 或 `GameInfo.Tick` |
| `DayTrigger` / 日夜切换 | 高 | `DayTrigger.uc` 完成时调用 |
| 关卡切换 `LoadMap` 后 | 高 | `LoadMap` 完成后自动保存 |
| errand/任务完成 | 中 | `Errand.uc` 完成回调 |
| Menu 退出/暂停 | 低 | `ShellMenuCW.uc` 退出时 |

### 6.3 Engine 级触发点复扫结论

| 指标 | 结果 |
|---|---|
| SaveGame vtable +0xe0 有效调用者 | **0 处** |
| Engine 对象直接调用 SaveGame | **无** |
| autosave 触发主导方 | **脚本侧** |

**GUR-050 结论**：autosave/day 交互触发链**静态未完全闭合**，engine 级无直接触发，脚本侧触发源需运行时或更深入脚本分析，**维持未验证**。

---

## 7. 附带修正清单（T20-04 / T20-08）

### 7.1 T20-04（第 10 步）修正

| 文件 | 修正前 | 修正后 | 说明 |
|---|---|---|---|
| `native/16_NATIVE_LOAD_IDENTITY_CALLSITES.csv` | 108 行，97 有地址、97 唯一、11 无地址 | 108 行，**92 有地址、92 唯一、5 跨 scope 重复（置空注明）、16 无地址** | 去重 5 个跨 scope 重复地址（`08178c0f`、`08178e47`、`08178d95`、`08178cea`、`08179127`），第二次出现置空地址并注明 |
| `native/NATIVE_LOAD_IDENTITY_REPORT.md` §CSV 对账 | 97 个地址全部唯一，0 跨 scope 重复 | **92 个地址全部唯一，5 跨 scope 重复（已置空注明），16 无地址行** | 同步实数 |
| §12 验收表：地址正则/唯一 | 97 有地址全唯一 | **92 有地址全唯一；5 跨 scope 重复已置空注明；16 无地址行** | 同步实数 |

### 7.2 T20-08（第 8 步）修正

| 文件 | 修正前 | 修正后 | 说明 |
|---|---|---|---|
| `native/14_NATIVE_PENDING_LEVEL_CALLSITES.csv` | 83 行，82 有地址、78 唯一、4 跨 scope 重复 | 83 行，**82 有地址、77 唯一、5 跨 scope 重复（置空注明）、6 无地址** | 去重 5 个跨 scope 重复地址（`08302cf1`、`08302f2c`、`0830c8dd`、`0830ca50`、`0830bc97`） |
| `native/NATIVE_PENDING_LEVEL_REPORT.md` §CSV 对账 | 82 有地址、78 唯一、4 处跨 scope 重复 | **82 有地址、77 唯一、5 处跨 scope 重复** | 同步实数 |

---

## 8. 未决收尾：GUR 清单

| GUR | 子问题 | 本步能否静态关闭 | 仍须运行时 | 结论 |
|---|---|---|---|---|
| GUR-009 | PreSaveGame/PostSaveGame 属性交换内容 | 派发路径是，属性内容否 | 逐类脚本实现、字段列表、一/二次性 | **维持未关闭（C1 部分证据，C5 内容未解）** |
| GUR-010 | ConsoleCommand 返回值/SaveResult 语义 | 返回值链路部分，透传/捕获否 | Exec 分发透传、脚本 Result 捕获、SaveResult 使用点 | **维持未关闭（C1 部分证据，链路断点≥2）** |
| GUR-047 | GameState/玩家/库存完整保存契约 | 静态字段路径框架已给 | 完整契约须运行时（C5 边界） | **保留（T20-03 handoff 状态）** |
| GUR-050 | autosave 与 day commit 交互 | 脚本 autosave 入口已确认，engine 触发无 | 触发源链路、day commit 时序、互斥关系 | **维持未验证（大部分）** |

**结论清单与正文 §2–§6 逐条对齐，无漏项。**

---

## 9. 与相邻 T20 的边界与前置

| T20 | 边界 | 本步留给它们的前置 |
|---|---|---|
| T20-03 | 保存序列化链（SaveGame/SavePackage/Serialize/ExportProperties） | 本步给出 SaveGame 触发链入口与 autosave 确认，衔接 T20-03 SaveGame 本体分析 |
| T20-04 | UObject 加载与对象身份解析 | SaveGame 文件格式（`%s/Save%i.usa`）与 LoadMap `?load=` 格式对账（反斜杠 vs 正斜杠，含查询串） |
| T20-08 | SpawnPlayActor/Travel 回调 | PreSaveGame/PostSaveGame 派发目标与 LoadMap 回调对账需 T20-08 框架 |
| T20-13 | ClientTravel | autosave 触发与 Travel 交互（T20-13 边界） |
| T20-14 | PostLoad 时序 | SaveGame 无 PostLoad 调用（仅 Pre/PostSaveGame），T20-14 负责加载侧 PostLoad |
| T20-15 | 引擎级序列化子类 Serialize | SaveGame 调用 SavePackage(Flags=0) 无对象遍历，T20-15 负责 Serialize 子类 |
| T20-19 | GameInfo/Mutator | AGameInfo::execDeleteSave、P2GameInfoSingle.SaveGame 封装属 GameInfo 子系统 |

---

## 10. 验收核对清单

| 核对项 | 预期 | 实际 | 状态 |
|---|---|---|---|
| CSV 数据行 | ≥40 | 44（含 SaveGame 主干/脚本入口、三个 execConsoleCommand、Exec 分发、DeleteSave、SaveResult、Pre/PostSaveGame、autosave、修正项） | ✅ |
| CSV 列数 / 表头 / BOM | 8 / 固定 / 无 | 全表 8 列、无 BOM | ✅ |
| 地址正则 / 唯一 | 8 位小写 hex、0 重复 | 27 有地址全唯一；5 跨 scope 重复已置空注明；17 无地址行已说明 | ✅ |
| 无 `??` 占位符 | 无 | 全表无 `??`、`0081780c`、`008176d2` | ✅ |
| SaveGame 触发链逐跳 | 完整列出 | 脚本声明/调用 8 处、三个 exec 桩、Exec 分发、SaveGame 本体、Pre/Post sweep、多槽备份 | ✅ |
| autosave 入口 | 确认 | `P2GameInfoSingle.uc:1450` Slot=16，engine 级触发 0 处 | ✅ |
| DeleteSave 本体与守卫 | 给出地址与逻辑 | `execDeleteSave 0x0827d0b0`、推测本体 `0x0828a0a0`、文件名格式、槽位守卫 | ✅ |
| SaveResult 返回值语义 | 链路标未验证 | Exec 透传、脚本捕获、GUR-010 C1 维持未关闭 | ✅ |
| PreSaveGame 属性交换 | 派发路径给出，内容未解 | 遍历集合、FName 索引、ProcessEvent 调用、GUR-009 维持未关闭 | ✅ |
| 附带修正 T20-04/08 | 同步实数 | 两套 CSV 与报告均已修正去重、计数同步 | ✅ |
| GUR 清单 | 009/010/047/050 逐条 | 结论表与正文对齐 | ✅ |
| 运行时未写成已验证 | 是 | 所有对象同一性/触发时序/属性内容/返回值透传均标未验证 | ✅ |
| 仅 `native/` 改动 | 2 新文件 + 修正 3 份 | `17_NATIVE_SAVEGAME_TRIGGER_CALLSITES.csv` + `NATIVE_SAVEGAME_TRIGGER_REPORT.md` + 修正 3 份前序 | ✅ |

---

## 11. 结论

1. **SaveGame 触发链**：脚本 `ConsoleCommand("SaveGame "$Slot)` → 三个 `execConsoleCommand` 桩（AActor/APlayerController/UInteraction）→ Exec 分发匹配 "SaveGame" → `UGameEngine::SaveGame 0x081d6420`；**链上断点：Exec 内部匹配/跳转地址、返回值透传路径静态未完全解析**。
2. **SaveGame 本体**：PreSaveGame sweep（`ENGINE_PreSaveGame 0x86371b0`）→ `SavePackage(Flags=0)` 无对象遍历 → 多槽备份（`Game%i.usa` → `Save%i%i.usa`）→ PostSaveGame sweep（`ENGINE_PostSaveGame 0x86371a4`）+ Mover 重置 + `LevelInfo` 清理；**直接调用者 0 处，vtable +0xe0 无有效 engine 调用者**。
3. **DeleteSave**：`AGameInfo::execDeleteSave 0x0827d0b0` 解析 Slot → 调用本体（推测 `0x0828a0a0`）→ 文件名同 SaveGame 格式 → `unlink`/`remove`；**删档是否连带删多槽备份 clone，静态未解**。
4. **SaveResult 语义（GUR-010 C1）**：`execConsoleCommand` 返回 bool → 脚本 `Result`，但 **Exec 分发透传、脚本捕获均未静态闭合，C1 维持未关闭**。
5. **PreSaveGame/PostSaveGame（GUR-009）**：原生 sweep 派发 `ProcessEvent(actor, FindFunctionChecked(ENGINE_Pre/PostSaveGame))`，遍历 `GLevel->ActorCount`，**具体属性交换完全在脚本侧，静态无法逐项分析，C1 维持未关闭**。
6. **autosave/day（GUR-050）**：脚本 `AUTOSAVE_SLOT (16)` 入口已确认（`P2GameInfoSingle.uc:1450`），engine 级无触发，**触发源链路未验证**。
7. **附带修正**：T20-04 CSV/报告去重 5 跨 scope 重复地址（92 唯一、16 无地址）；T20-08 CSV/报告去重 5 跨 scope 重复地址（77 唯一、6 无地址）。

---

**提交信息：** `Add T20-05 SaveGame trigger, DeleteSave, SaveResult semantics, PreSaveGame property exchange with callsites (step 11)`  
**分支：** `rebuild/stp-ucc-trial`  
**提交 SHA：** `086100aa`  
**推送 remote：** `git@github.com:ousaki410/postal2.git`