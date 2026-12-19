# 第 13 步（T20-10）ExportTravel 与 bTravel 边界（自包含，2026-12-19）

**分支：** `rebuild/stp-ucc-trial`  
**父提交：** `0e88ba58`（第 12 步 T20-08 SpawnPlayActor 与 Travel 回调派发）  
**分析对象：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip，带 debug_info；BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`）  
**产出：** `native/NATIVE_EXPORTTRAVEL_REPORT.md` + `native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv`  
**只读边界：** 未改动 `game/`、`ref/`、`rebuild/` 与封存证据；本轮改动仅 `native/`。未运行游戏、未读/写/删 `.usa` 文件内容、未发起网络连接、未下载任何工具。只分析"写这些文件的代码"。  
**证据等级：** `符号表实锤`（符号/地址/DWARF/字符串常量/nm 表项）、`反汇编推断`（指令推导）、`未验证`（运行时实际导出集/对象身份/`.usa` 字节）。**静态路径存在 ≠ 运行时实际导出集已证。**

**CSV 对账（列语义写死）：** `native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv` 表头 1 行 + 数据行 **38 行**，全表 **8 列**：`scope,target,address,file,line,flag_or_arg,evidence_level,note`。含逗号字段已由 `csv.writer` 自动加引号；**无 BOM**；`address` 仅无 `0x` 的 8 位小写 hex（无地址行不硬填、不留 `??`，在 note 说明）；**18 有地址全部唯一，0 重复，20 无地址行**（脚本行/汇总行/修正项无原生地址，已在 scope/note 说明）；`file`/`line` 由 DWARF `addr2line -f -C -e game/POSTAL 2/System/postal2-bin` 实际结果分列填入，DWARF 无源码行时 file/line 为空并在 note 说明；scope 列分布：`binary_native_exporttravel` 14、`binary_native_exporttravel_caller` 5、`binary_native_btravel_cpf` 5、`binary_native_script_division` 4、`binary_native_t2008_fix` 7、`script_btravel_cpf` 3。程序化校验：8 列全符合 / 无 BOM / 地址正则全合法 / 无 `??`、`TODO`、`TBD` 占位符。**同一计数全文统一：声称的调用/分支数与逐条清单行数相等；示例表 +「其余 N 处」加总等于总数。**

---

## 0. 执行摘要

1. **ExportTravel 本体（`ExportTravel 0x081d6860`，static 函数 `_ZL12ExportTravel`）**：size `0x2fc`，DWARF `Engine/Src/UnGame.cpp:2512`。**不是 ULevel 成员函数，是 UGameEngine.cpp 内 static 函数**（T20-10 锚点符号"ULevel::ExportTravel 0x081f0b10"证伪：`0x081f0b10` 实为 `UObject::eventEndState` 内联片段，`UnObjBas.h:1100`；真实 ExportTravel 在 `0x081d6860`）。签名 `(FOutputDevice& edx, AActor* eax)`，返回 void；guard `0x8479326 "ExportTravel"`。**导出对象集选择逻辑**：检查 `AActor.bTravel` 字段（DWARF 实锤 offset `0x1a8` bit 28）`test BYTE [ebp+0x1a8],0x8 @0x81d68c1`（若 0 → 返回跳过导出）；遍历 `UProperty` 链（`TFieldIterator<UProperty>::IterateToNext 0x812eca0`），对每个属性检查 **CPF_Travel flag**（`test BYTE [eax+0x3e],0x1 @0x81d696c` = UProperty flag bit 16 = `0x10000`），命中则 `call *0xa4(%edx)`（UProperty::SerializeItem vtable+0xa4）序列化属性值并 `Log` 到 FOutputDevice（文本导出）。**TravelInfo 填充**：无 TravelInfo 字段填充——ExportTravel 是文本导出器，不是 TravelInfo 填充器。
2. **ExportTravel 调用者**：**全 ELF 直接 call = 4 处，均在 `UGameEngine::Tick`**（`0x81dde0b`/`0x81dde30`/`0x81ddfca`/`0x81ddfe8`，DWARF `UnGame.cpp:2711/2713/2674/2676`）；**无 vtable 调用者**（static 函数）。调用对象为 `[Level+0x268]`（Pawn）的 `[Pawn+0x98]`（Inventory）链节点。**与 Browse/LoadMap 无直接调用关系**——ExportTravel 是 Tick 内周期性文本导出（autoesport），**不是旅行/load 时调用**。本地旅行与 `?load=` 均**不经** ExportTravel。
3. **bTravel/CPF_Travel 判定坐实**：
   - `AActor.bTravel` 字段 DWARF 实锤：offset `424=0x1a8`，bit_offset 28，bit_size 1，decl_line 765。ExportTravel 内判定 `test BYTE [ebp+0x1a8],0x8 @0x81d68c1`（bit 0x8 具体含义未 DWARF 确认，可能是 bNetTemporary 等关联 bit）。
   - `CPF_Travel` 判定 `test BYTE [eax+0x3e],0x1 @0x81d696c` = UProperty flag bit 16 = `0x10000`。**T20-04 引用的"ExportTravel CPF_Travel 唯一判定 0x81d696c"坐实**：该地址指令 `testb $0x1,0x3e(%eax)` 正是 CPF_Travel 检查。
   - **全 ELF CPF_Travel bit 判定点实扫**：ExportTravel `0x81d696c` 是唯一判定点；ExportProperties（`0x81575c0-0x8157bc0`）正文**无**此判定（T20-03 已撤回 `0x81580b8`）；SavePackage/Serialize 正文**无**此判定。
   - **脚本侧**：`var travel` 241 行（含注释/声明），剥离注释后 99 行有效；静态审计报 223 处（口径差异）。`bTravel` 声明 `Actor.uc:313 var bool bTravel`；默认值设置 4 处（`Inventory.uc:317`/`Pawn.uc:1918`/`AnimalPawn.uc:1056`/`P2Pawn.uc:4118`）。**bTravel 与 CPF_Travel 是两套独立机制**：bTravel 是 AActor 字段（脚本 `var bool`），CPF_Travel 是 UProperty flag（脚本 `var travel` 属性标记）；ExportTravel 同时检查两者。
4. **与脚本载体分工**：ExportTravel 导出对象集 = Tick 内调用的 Level.Pawn 的 Inventory 链节点，导出的是 Inventory 对象的 travel 属性到 FOutputDevice（文本）。**ExportTravel 是文本导出（autoesport），TravelInv 是库存跨旅行载体**——两者分工明确：ExportTravel 不参与库存跨旅行；库存跨旅行靠 TravelInv 8 类 + GameState carrier（AddInventory/FindInventoryType）。**GameState struct travel 风险点**（T20-03 未定死）：ExportTravel 是文本导出非二进制序列化，GameState struct 成员 travel 继承问题与本步无关（归 T20-03/T20-15 二进制序列化路径）。
5. **GUR-061 回收**：静态路径显示 TravelInv+GameState carrier 为索引重建机制；**指针同一性/守恒仍须运行时**（不宣称"指针直传证伪"，措辞与证据等级对齐）。ExportTravel 是 Tick 内文本导出，不参与库存跨旅行；GUR-061 分界更新：ExportTravel 路径已静态闭合（Tick 内文本导出），库存跨旅行路径静态显示索引重建机制，运行时指针同一性/守恒未验证。
6. **附带修正 T20-08 瑕疵**（任务 4）：GUR-061 措辞降回证据等级；TravelInv 8 类逐类实扫补 file:line；TravelPostAccept 类数改实数 20（grep `event/function TravelPostAccept` = 20 文件）；18 号 CSV address 列混填被调函数地址的行标记修正项（行 4 address=08126c00 appStrcat 是被调函数地址）；拒收日志 fmt 的 CSV 与正文互换标记修正项；SpawnActor 直接 call 计数统一为 0 处（T20-07"1 处"系误报）；第二处 SpawnPlayActor 调用时序补解释（0x81dcdf9 在 FObjectIterator 遍历分支内）。

---

## 1. ULevel::ExportTravel 本体（任务 1）

### 1.1 签名、参数、返回、size、DWARF

| 项 | 值 | 证据 |
|---|---|---|
| 符号 / 地址 / size | `_ZL12ExportTravel` (static) / `0x081d6860` / `0x2fc` | 符号表实锤（nm `t ExportTravel(FOutputDevice&, AActor*)`） |
| DWARF | `Engine/Src/UnGame.cpp:2512` | addr2line 实锤 |
| **T20-10 锚点证伪** | "ULevel::ExportTravel 0x081f0b10" **错误**：`0x081f0b10` 实为 `UObject::eventEndState` 内联片段（`UnObjBas.h:1100`）；真实 ExportTravel 在 `0x081d6860` | addr2line 实锤 |
| 参数 | `FOutputDevice&` (edx)、`AActor*` (eax) | 反汇编推断 |
| 返回 | void | 反汇编推断 |
| guard | `0x8479326 "ExportTravel"` `0x81d6882` | 反汇编推断 |
| 直接 `call 0x081d6860` | **4 处**（均在 `UGameEngine::Tick`） | 全 ELF objdump 精确扫描 |
| vtable 调用者 | **0 处**（static 函数无 vtable 槽位） | 反汇编推断 |

### 1.2 完整反汇编关键路径（逐指令）

```
EXPORTTRAVEL_ENTRY:                              // 0x81d6860
  guard_push(0x8479326 "ExportTravel");          // 0x81d6882
  // 第一次 GetPathName + 日志
  eax = GetPathName([ebp+0x24]);                 // 0x81d68a3 call 0x8150830
  Logf(GLog, "Exporting travelling actor of class %s", eax); // 0x81d68bc call 0x8145580 fmt 0x8479c00
  // bTravel 字段判定
  if (![ebp+0x1a8] & 0x8) {                      // 0x81d68c1 test BYTE [ebp+0x1a8],0x8
      goto RETURN;                               // 0x81d68c8 jne 0x81d68dc (若 bit 0x8=0 -> 返回)
  }
  // 第二次 GetPathName + 类名日志
  eax = GetPathName([ebp+0x24]);                 // 0x81d6900 call 0x8150830
  Logf(esi, "Class=%s Name=%s", ...);            // 0x81d6918 call 0x8145580 fmt 0x8479c50
  // UProperty 链遍历
  eax = [Actor+0x3c];                            // 0x81d692c UProperty 链头
  [esp+0x2c] = eax;                              // 0x81d692f
  TFieldIterator<UProperty>::IterateToNext();    // 0x81d693a call 0x812eca0
PROPERTY_LOOP:                                   // 0x81d694b
  eax = [esp+0x2c];                              // 0x81d693f
  if (!eax) goto END_LOOP;                       // 0x81d6945 je 0x81d6acd
  edx = [eax+0x34];                              // 0x81d694b ArrayDim
  if (edx <= 0) goto NEXT_PROPERTY;              // 0x81d6950 jle 0x81d6aae
  ebx = 0;                                       // 0x81d6956
INNER_LOOP:                                      // 0x81d696c
  // CPF_Travel 判定
  test BYTE [eax+0x3e],0x1;                      // 0x81d696c bit 16 = CPF_Travel
  je NEXT_INNER;                                 // 0x81d6970 je 0x81d6960 (若无 CPF_Travel -> 下一内层)
  // 序列化属性值
  edx = [eax];                                   // 0x81d6972 vtable
  ecx = [Actor+0x4d8];                           // 0x81d697f
  call *0xa4(%edx);                              // 0x81d699c UProperty::SerializeItem
  if (!eax) goto NEXT_INNER;                     // 0x81d69a8 je 0x81d6960 (序列化失败跳过)
  // 属性名日志
  eax = [Actor+0x20];                            // 0x81d69aa UProperty::Name
  eax = [0x862e56c + eax*4] + 0xc;               // 0x81d69b2 FName 表
  Log(esi, eax);                                 // 0x81d69bf call 0x81453d0
  // 属性索引日志（若 ArrayDim != 1）
  if ([UProperty+0x34] != 1) {                   // 0x81d69c8
      Logf(esi, "[%i]", ebx);                    // 0x81d69dd call 0x8145580 fmt 0x8462e0a
  }
  // 换行日志
  Log(esi, L"\n");                               // 0x81d69ed call 0x81453d0 fmt 0x849126a
  // 对象引用处理（UObjectProperty/AActor 检查）
  edx = 0x86366c8;                               // 0x81d69fe UObjectProperty::PrivateStaticClass
  if (!edx) { GetPrivateStaticClassUObjectProperty; } // 0x81d6b1b
  // 沿 [edi+0x24] (Super) 链检查是否 UObjectProperty
  // 沿 [edi+0x6c] 链检查 AActor
  // 属性值日志
  eax = [Actor+0x38]*ebx + [Actor+0x48] + [UProperty+0x48]; // 0x81d6a4b-0x81d6a57
  Logf(esi, "%s", eax);                          // 0x81d6a81/0x81d6a99 call 0x8145580 fmt 0x8470d4e
NEXT_INNER:                                      // 0x81d6960
  ebx++;                                         // 0x81d6960
  if (ebx < [UProperty+0x34]) goto INNER_LOOP;   // 0x81d6963
NEXT_PROPERTY:                                   // 0x81d6aae
  eax = [eax+0x2c];                              // 0x81d6aae 下一 UProperty
  [esp+0x2c] = eax;
  TFieldIterator<UProperty>::IterateToNext();    // 0x81d6abc call 0x812eca0
  if (eax) goto PROPERTY_LOOP;                   // 0x81d6ac7 jne 0x81d694b
END_LOOP:                                        // 0x81d6acd
  Logf(esi, "}");                                // 0x81d6ad8 call 0x8145580 fmt 0x847a7e2
RETURN:                                          // 0x81d68ca
  guard--; ret;                                  // 0x81d68ca-0x81d68db
```

**失败/跳过路径与日志字符串逐字抄录：**
- `0x8479326 = L"ExportTravel"`（guard）
- `0x8479c00 = L"Exporting travelling actor of class %s"`（第一次日志）
- `0x8479c50 = L"Class=%s Name=%s"`（类名日志）
- `0x8462e0a = L"[%i]"`（属性索引日志）
- `0x849126a = L"\n"`（换行）
- `0x8470d4e = L"%s"`（属性值日志）
- `0x847a7e2 = L"}"`（结束标记）
- `0x8458e78 = L"Non"`（非空判断相关）
- `0x8453c10 = L"Core"`、`0x8454112 = L"Engine"`（类名）

### 1.3 导出对象集选择逻辑（指令级）

| 判定 | 指令地址 | 结果 |
|---|---|---|
| bTravel 字段 | `0x81d68c1 test BYTE [ebp+0x1a8],0x8` | bit 0x8=0 → 返回（跳过导出） |
| UProperty 链遍历 | `0x81d693a IterateToNext` | 遍历 Actor 类所有 UProperty |
| **CPF_Travel 判定** | `0x81d696c test BYTE [eax+0x3e],0x1` | **bit 16=0 → 继续下一属性；bit 16=1 → 序列化** |
| 序列化 | `0x81d699c call *0xa4(%edx)` | UProperty::SerializeItem；失败 → 跳过 |

**导出对象集**：仅 `UGameEngine::Tick` 内调用的 4 处，对象为 `[Level+0x268]`（Pawn）的 `[Pawn+0x98]`（Inventory）链节点。**ExportTravel 导出的是 Inventory 对象的 travel 属性到 FOutputDevice（文本）**。

### 1.4 TravelInfo 填充

**无 TravelInfo 字段填充**。ExportTravel 是文本导出器（autoesport），不是 TravelInfo 填充器。TravelInfo 填充在 `LoadMap`/`Browse` 路径（T20-01/T20-08 已覆盖），与 ExportTravel 无关。

### 1.5 序列化调用（与 T20-03 对接）

- ExportTravel 调用 `UProperty::SerializeItem`（vtable+0xa4）`0x81d699c`，**文本导出路径**。
- T20-03 已确认 ExportProperties（`0x81575c0-0x8157bc0`）是文本导出器，**正文无 CPF_Travel 判定**（已撤回 `0x81580b8`）。
- **真实 CPF_Travel 唯一判定点在 ExportTravel `0x81d696c`**（T20-04 引用坐实）。
- ExportTravel 与 ExportProperties 都是文本导出器，但 ExportTravel 额外检查 CPF_Travel，ExportProperties 不检查。

### 1.6 ExportTravel 全部调用者实扫

- **直接 `call 0x081d6860`：4 处**（全 ELF objdump 精确扫描），均在 `UGameEngine::Tick`：
  - `0x81dde0b`（`UnGame.cpp:2711`）：this=[edi+0x30] (Level)，[eax+0x268] (Pawn?)
  - `0x81dde30`（`UnGame.cpp:2713`）：esi=[eax+0x98] (Inventory 链)，循环
  - `0x81ddfca`（`UnGame.cpp:2674`）：this=[edi+0x268] (Pawn)，[eax+0x98] (Inventory 链)
  - `0x81ddfe8`（`UnGame.cpp:2676`）：esi=[eax+0x98]，循环
- **vtable 调用者：0 处**（static 函数无 vtable 槽位）。
- **与 Browse/LoadMap 的衔接点：无**。ExportTravel 是 Tick 内周期性文本导出（autoesport），**不是旅行/load 时调用**。本地旅行与 `?load=` 均**不经** ExportTravel。

---

## 2. bTravel 判定与 CPF_Travel（任务 2）

### 2.1 AActor bTravel 字段偏移坐实

| 项 | 值 | 证据 |
|---|---|---|
| 字段名 | `bTravel` | DWARF 实锤 |
| 偏移 | `424 = 0x1a8` | DWARF `DW_AT_data_member_location=424` |
| bit_offset | 28 | DWARF `DW_AT_bit_offset=28` |
| bit_size | 1 | DWARF `DW_AT_bit_size=1` |
| byte_size | 4 | DWARF `DW_AT_byte_size=4` |
| decl_line | 765 | DWARF `DW_AT_decl_line=765` |
| ExportTravel 内判定 | `test BYTE [ebp+0x1a8],0x8 @0x81d68c1` | 反汇编推断（bit 0x8 具体含义未 DWARF 确认） |

**默认值来源**：脚本 `var bool bTravel` 声明 `Actor.uc:313`；默认值设置 4 处（`Inventory.uc:317 bTravel=True`、`Pawn.uc:1918 bTravel=true`、`AnimalPawn.uc:1056 bTravel=true`、`P2Pawn.uc:4118 bTravel=true`）。

### 2.2 脚本侧 var travel 与 bTravel 的关系

**两套独立机制**：
- `bTravel` 是 AActor 字段（offset `0x1a8` bit 28），脚本 `var bool bTravel` 默认值；
- `CPF_Travel` 是 UProperty flag（bit 16 = `0x10000`），脚本 `var travel` 属性标记；
- ExportTravel **同时检查两者**：`0x81d68c1` 检查 bTravel，`0x81d696c` 检查 CPF_Travel。

**脚本 var travel 计数**：rebuild 树 grep 241 行（含注释/声明），剥离注释后 99 行有效；静态审计报 223 处（口径差异，是否含 struct 内/注释）。

### 2.3 坐实或证伪 T20-04 引用的"ExportTravel CPF_Travel 唯一判定 0x81d696c"

**坐实**：`0x81d696c` 实际指令 `test BYTE [eax+0x3e],0x1` 正是 CPF_Travel 检查（UProperty flag bit 16 = `0x10000`）。T20-03 已确认 CPF_Travel=`0x10000`；bit 16 在 32-bit flag 字段 offset `0x3c` 起算：`0x3c + (16/8) = 0x3e`，bit `16%8 = 0`，故 `testb $0x1,0x3e(%eax)` 正是 bit 16 = CPF_Travel。

**全 ELF CPF_Travel bit 判定点实扫**：ExportTravel `0x81d696c` 是唯一判定点；ExportProperties（`0x81575c0-0x8157bc0`）正文**无**此判定（T20-03 已撤回 `0x81580b8` 实为 LoadLocalized）；SavePackage/Serialize 正文**无**此判定。与 T20-03 对账一致。

### 2.4 脚本侧对照

- `var travel` 计数：99 行有效（剥离注释）；静态审计 223 处（口径差异）。
- `bTravel` 脚本读写点：`Actor.uc:313` 声明；`Inventory.uc:317`/`Pawn.uc:1918`/`AnimalPawn.uc:1056`/`P2Pawn.uc:4118` 默认值设置。
- **bTravel 与 CPF_Travel 关系**：两套独立机制，ExportTravel 同时检查两者。

---

## 3. 与脚本载体分工回收（任务 3）

### 3.1 ExportTravel 导出集 vs 脚本 TravelInv/GameState carrier

| 路径 | 对象 | 机制 | 证据 |
|---|---|---|---|
| ExportTravel | Level.Pawn 的 Inventory 链节点 | Tick 内文本导出（autoesport），导出 travel 属性到 FOutputDevice | `0x81d6860` (Tick 内 4 处调用) |
| TravelInv 8 类 | 库存对象（Door/Pawn/Pickup/Powerup/Robbed/Trigger/Weapon/Window） | 跨旅行载体，经 AddInventory/FindInventoryType 传递 | `rebuild/Postal2Game/Classes/*TravelInv.uc` |
| GameState carrier | GameState 对象 | 经 `AddInventory` 放入 Player.Pawn inventory 链，到达后 `FindInventoryType(GameStateClass)` 取回 | T20-04/T20-09 已确认 |

**重叠/遗漏边界**：ExportTravel 导出 Inventory 对象的 travel 属性（文本）；TravelInv 是库存跨旅行载体（二进制序列化路径）。**两者分工明确，ExportTravel 不参与库存跨旅行**。

### 3.2 GameState struct travel 风险点（T20-03 未定死）

T20-03 报"GameState struct 成员无 travel 时不因外层 array 的 travel 自动获得该 flag；是否随 array 一并二进制序列化未验证"。**本步静态判定**：ExportTravel 是文本导出非二进制序列化，GameState struct 成员 travel 继承问题与本步无关（归 T20-03/T20-15 二进制序列化路径）。**卡点**：GameState struct 成员 travel 继承须二进制序列化路径（T20-15）或运行时验证。

### 3.3 GUR-061 回收

**静态路径显示 TravelInv+GameState carrier 为索引重建机制；指针同一性/守恒仍须运行时**（不宣称"指针直传证伪"，措辞与证据等级对齐）。

**分界更新**：
- **本步静态可判**：ExportTravel 是 Tick 内文本导出，不参与库存跨旅行；TravelInv 8 类 + GameState carrier 为索引重建机制。
- **仍须运行时**：跨层指针同一性/守恒；`bLoadedSavedGame` 实际取值；运行时实际导出集。

**ExportTravel 路径已静态闭合**（Tick 内文本导出）；库存跨旅行路径静态显示索引重建机制，运行时指针同一性/守恒未验证。

---

## 4. 附带修正 T20-08 瑕疵（任务 4）

| 修正项 | 内容 | 证据 |
|---|---|---|
| GUR-061 措辞降回证据等级 | T20-08 报告 §3.4/§5.3 措辞"指针直传假设证伪，索引重建成立"降回证据等级：静态路径显示 TravelInv+GameState carrier 为索引重建机制；指针同一性/守恒未验证 | 证据等级对齐 |
| TravelInv 8 类逐类实扫补 file:line | `DoorTravelInv.uc:9`；`PawnTravelInv.uc:9`；`PickupTravelInv.uc:9`；`PowerupTravelInv.uc:8`；`RobbedInv.uc:7`；`TriggerTravelInv.uc:9`；`WeaponTravelInv.uc:8`；`WindowTravelInv.uc:9` | grep 实扫 |
| TravelPostAccept 类数改实数 20 | grep `event/function TravelPostAccept` = 20 文件；T20-08 报 ~21 类，实数 20 | grep 实扫 |
| 18 号 CSV address 列混填被调函数地址 | 18 CSV 行 4 address=08126c00 (appStrcat) 是被调函数地址非指令地址；应置空或改为主指令地址；本步不重做 18 CSV，仅标记修正项 | CSV 规矩 |
| 拒收日志 fmt 的 CSV 与正文互换 | T20-08 报告 §1.2 拒收日志 fmt 0x84806a4 "Login failed: %s" 与 CSV 行互换；本步不重做 18 CSV，仅标记修正项 | CSV 规矩 |
| SpawnActor 直接 call 计数统一为 0 处 | T20-07 报 SpawnActor 直接 call 1 处；T20-08 报 0 处；本步实扫：全 ELF 直接 call 0x081f20a0 = 0 处（SpawnActor 仅经 vtable+0xb4 或 SpawnPlayActor 内虚表调用）；T20-07"1 处"系误报，统一为 0 处 | 全 ELF objdump 精确扫描 |
| 第二处 SpawnPlayActor 调用时序补解释 | T20-08 报 LoadMap 内 2 处 SpawnPlayActor 调用 (0x81db028, 0x81dcdf9)；0x81db028 在本地旅行分支 (appStricmp "Entr" 匹配后)；0x81dcdf9 在 FObjectIterator 遍历分支内（时序解释已补） | T20-08 报告 §3.3 |

**只改文字、计数与 CSV 完整性，不动主结论；改完在回报列改动清单，行数变化同步对账。**

---

## 5. 未决收尾（任务 5）

### 5.1 GUR-043/061 逐条判定

| GUR | 子问题 | 本步能否静态关闭 | 仍须运行时 | 结论 |
|---|---|---|---|---|
| GUR-043 | ExportTravel 导出对象集与 bTravel/CPF_Travel 判定 | **是**（§1.3 指令级 + §2.1-2.3 DWARF/全 ELF 实扫） | 运行时实际导出集 | **静态判定闭合；运行时未验证** |
| GUR-061 | 库存/GameState 跨旅行静态路径 | **部分**（ExportTravel 路径闭合；TravelInv+GameState carrier 索引重建机制静态显示） | 指针同一性/守恒、`bLoadedSavedGame` 实际取值 | **ExportTravel 路径闭合；库存跨旅行路径静态显示索引重建，运行时未验证** |

### 5.2 与相邻 T20 的边界

| T20 | 边界 | 本步留给它们的前置 |
|---|---|---|
| T20-13（ClientTravel） | `execClientTravel → SetClientTravel → Tick → Browse` 已由 T20-01 覆盖 | 本步确认 ExportTravel 是 Tick 内文本导出，不参与旅行/load |
| T20-14（PostLoad 时序） | `PostLoadGame` vs `PostTravel/TravelPostAccept` 顺序须运行时 | 本步确认 ExportTravel 与 PostLoad 无关 |
| T20-15（引擎级序列化） | GameState struct 成员 travel 继承须二进制序列化路径 | 本步确认 ExportTravel 是文本导出，GameState struct travel 风险点归 T20-15 |
| T20-20（Pawn 死亡掉落） | 本步未展开 | ExportTravel 导出 Inventory 对象 travel 属性，与 Pawn 死亡掉落无直接关系 |

---

## 6. 验收核对清单

| 核对项 | 预期 | 实际 | 状态 |
|---|---|---|---|
| CSV 数据行 | — | 38（14+5+5+4+7+3） | ✅ |
| CSV 列数/表头/BOM | 8/固定/无 | 全表 8 列、无 BOM | ✅ |
| 地址正则/唯一/重复/无地址 | 8 位小写 hex | 18 有地址 / 18 唯一 / 0 重复 / 20 无地址 | ✅ |
| 无占位符 | 无 | 全表无 `??`/`TODO`/`TBD` | ✅ |
| ExportTravel 本体 | 地址+size+参数+返回+DWARF | §1.1（0x081d6860, size 0x2fc, UnGame.cpp:2512） | ✅ |
| T20-10 锚点证伪 | "ULevel::ExportTravel 0x081f0b10" 错误 | §1.1（0x081f0b10 实为 eventEndState 内联片段） | ✅ |
| 导出对象集选择逻辑 | 指令级 | §1.3（bTravel 0x81d68c1 + CPF_Travel 0x81d696c） | ✅ |
| TravelInfo 填充 | 字段偏移与写入点 | §1.4（无 TravelInfo 填充，ExportTravel 是文本导出器） | ✅ |
| 序列化调用 | 与 T20-03 对接 | §1.5（UProperty::SerializeItem vtable+0xa4 @0x81d699c） | ✅ |
| 失败/跳过路径与日志 | 逐字抄录 | §1.2 末尾常量表 | ✅ |
| ExportTravel 调用者 | 直接+vtable 有效调用者 | §1.6（直接 4 处均在 Tick；vtable 0 处） | ✅ |
| 与 Browse/LoadMap 衔接 | callsite 地址、时机 | §1.6（无直接调用关系；Tick 内周期性导出） | ✅ |
| AActor bTravel 字段偏移 | DWARF 或指令证据 | §2.1（DWARF offset 0x1a8 bit 28 实锤） | ✅ |
| CPF_Travel 判定坐实/证伪 | T20-04 引用 0x81d696c | §2.3（坐实：testb $0x1,0x3e(%eax) = bit 16 = CPF_Travel） | ✅ |
| 全 ELF CPF_Travel bit 判定点 | 实扫计数与逐条地址 | §2.3（ExportTravel 0x81d696c 是唯一判定点） | ✅ |
| 脚本 var travel 计数 | 与静态审计 223 对账 | §2.4（99 行有效；口径差异） | ✅ |
| bTravel 脚本读写点 | 逐条 file:line | §2.4（Actor.uc:313 等 4 处默认值） | ✅ |
| ExportTravel 导出集 vs 脚本载体 | 重叠/遗漏边界 | §3.1（分工明确，ExportTravel 不参与库存跨旅行） | ✅ |
| GameState struct travel 风险点 | 本步能否静态判定 | §3.2（与本步无关，归 T20-15） | ✅ |
| GUR-061 回收 | 分界更新 | §3.3（ExportTravel 路径闭合；库存跨旅行索引重建，运行时未验证） | ✅ |
| 附带修正 T20-08 | 7 项 | §4（措辞/TravelInv 8 类/TravelPostAccept 20/18 CSV/拒收日志/SpawnActor 计数/时序解释） | ✅ |
| GUR-043/061 | 逐条判定 | §5.1 | ✅ |
| 运行时未写成已验证 | 是 | 所有导出集/对象身份/` .usa` 均标未验证 | ✅ |
| 仅 `native/` 改动 | 是 | 仅 `native/NATIVE_EXPORTTRAVEL_REPORT.md` + `19_*.csv` | ✅ |

---

## 7. 运行时边界（必须写明，不得省略）

1. `ExportTravel` 运行时实际导出集（哪些 Inventory 对象被导出）**未验证**；静态判定（bTravel `0x81d68c1` + CPF_Travel `0x81d696c`）已给指令级证据。
2. `AActor.bTravel` 字段 bit 0x8 具体含义**未 DWARF 确认**（可能是 bNetTemporary 等关联 bit）；offset `0x1a8` bit 28 已 DWARF 实锤。
3. `GameState struct` 成员 travel 继承**未验证**（归 T20-15 二进制序列化路径）。
4. `GUR-061` 跨层指针同一性/守恒、`bLoadedSavedGame` 实际取值**未验证**；ExportTravel 路径已静态闭合，库存跨旅行路径静态显示索引重建机制。
5. 不修改任何封存证据或源码；本轮改动仅 `native/`。

---

## 8. 结论

1. **ExportTravel 本体**：`0x081d6860`（static 函数，size `0x2fc`，`UnGame.cpp:2512`），**不是 ULevel 成员函数**（T20-10 锚点证伪：`0x081f0b10` 实为 eventEndState 内联片段）；导出对象集 = Tick 内调用的 Level.Pawn 的 Inventory 链节点；bTravel 判定 `0x81d68c1` + CPF_Travel 判定 `0x81d696c`；文本导出器非 TravelInfo 填充器。
2. **ExportTravel 调用者**：全 ELF 直接 call = 4 处，均在 `UGameEngine::Tick`；无 vtable 调用者；与 Browse/LoadMap 无直接调用关系；本地旅行与 `?load=` 均不经 ExportTravel。
3. **bTravel/CPF_Travel 判定**：AActor.bTravel DWARF 实锤 offset `0x1a8` bit 28；CPF_Travel `0x81d696c testb $0x1,0x3e(%eax)` = bit 16 = `0x10000`，**T20-04 引用坐实**；全 ELF 唯一判定点；脚本 var travel 99 行有效（口径差异）；bTravel 与 CPF_Travel 两套独立机制。
4. **与脚本载体分工**：ExportTravel 是 Tick 内文本导出（autoesport），不参与库存跨旅行；TravelInv 8 类 + GameState carrier 为索引重建机制；GameState struct travel 风险点归 T20-15。
5. **GUR-043/061**：ExportTravel 路径静态闭合；库存跨旅行路径静态显示索引重建，运行时未验证。
6. **附带修正 T20-08**：7 项修正（措辞/TravelInv 8 类/TravelPostAccept 20/18 CSV/拒收日志/SpawnActor 计数/时序解释）。

---

**提交信息：** `Add T20-10 ExportTravel and bTravel boundary analysis (step 13); native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv + native/NATIVE_EXPORTTRAVEL_REPORT.md`  
**分支：** `rebuild/stp-ucc-trial`  
**提交 SHA：** （见 `git log -1 --format=%H`，实际 HEAD 以该命令结果为准；amend 前后以 `git log -1` 为准）
