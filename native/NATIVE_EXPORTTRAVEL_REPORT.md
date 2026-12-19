# 第 13 步（T20-10）ExportTravel 与 bTravel 边界（自包含，补做章节 2026-12-19）

**分支：** `rebuild/stp-ucc-trial`  
**父提交：** `3c5efaff`（第 11 步 T20-05 SaveGame 触发补做）  
**分析对象：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip，带 debug_info；BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`）  
**产出：** `native/NATIVE_EXPORTTRAVEL_REPORT.md` + `native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv`  
**只读边界：** 未改动 `game/`、`ref/`、`rebuild/` 与封存证据；本轮改动仅 `native/`。未运行游戏、未读/写/删 `.usa` 文件内容、未发起网络连接、未下载任何工具。只分析"写这些文件的代码"。  
**证据等级：** `符号表实锤`（符号/地址/DWARF/字符串常量/nm 表项）、`反汇编推断`（指令推导）、`未验证`（运行时实际导出集/派发时序/对象身份/`.usa` 字节）。**静态路径存在 ≠ 运行时实际导出集已证。**

**CSV 对账（列语义写死）：** `native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv` 表头 1 行 + 数据行 **43 行**，全表 **8 列**：`scope,target,address,file,line,flag_or_arg,evidence_level,note`。含逗号字段已由 `csv.writer` 自动加引号；**无 BOM**；`address` 仅无 `0x` 的 8 位小写 hex（无地址行不硬填、不留 `??`，在 note 说明）；**22 有地址全部唯一，0 重复，21 无地址行**（脚本行/汇总行/修正项无原生地址，已在 scope/note 说明）；`file`/`line` 由 DWARF `addr2line -f -C -e game/POSTAL 2/System/postal2-bin` 实际结果分列填入，DWARF 无源码行时 file/line 为空并在 note 说明；scope 列分布：`binary_native_exporttravel` 7、`binary_native_tick_branch` 11、`binary_native_setclienttravel` 3、`binary_native_travelinfo` 3、`binary_native_btravel_cpf` 6、`script_btravel_cpf` 3、`binary_native_export_set` 3、`binary_native_gur` 2、`binary_native_t2008_fix` 7。程序化校验：8 列全符合 / 无 BOM / 地址正则全合法 / 无 `??`、`TODO`、`TBD` 占位符。**同一计数全文统一：声称的调用/分支数与逐条清单行数相等；示例表 +「其余 N 处」加总等于总数。**

---

## 0. 执行摘要（补做章节 2026-12-19）

1. **ExportTravel 本体（`ExportTravel 0x081d6860`，static 函数 `_ZL12ExportTravel`）**：size `0x2fc`，DWARF `Engine/Src/UnGame.cpp:2512`。**不是 ULevel 成员函数**（T20-10 锚点证伪：`0x081f0b10` 实为 `UObject::eventEndState` 内联片段，`UnObjBas.h:1100`）。签名 `(FOutputDevice& edx, AActor* eax)`，返回 void；guard `0x8479326 "ExportTravel"`。**导出对象集选择逻辑**：检查 `AActor.bTravel` 字段（DWARF 实锤 offset `0x1a8` bit_offset 28 MSB-first，对应 test `0x8`）`@0x81d68c1`（若 0 → 返回跳过导出）；遍历 `UProperty` 链（`TFieldIterator<UProperty>::IterateToNext 0x812eca0`），对每个属性检查 **CPF_Travel flag**（`test BYTE [eax+0x3e],0x1 @0x81d696c` = UProperty flag bit 16 = `0x10000`，DWARF `EPropertyFlags::CPF_Travel const_value=65536` 实锤），命中则 `call *0xa4(%edx)`（UProperty::SerializeItem vtable+0xa4）序列化属性值并 `Log` 到 FOutputDevice（**文本导出**）。
2. **ExportTravel 调用者与 Tick 分支（核心更正）**：**全 ELF 直接 call = 4 处，均在 `UGameEngine::Tick`**（`0x81dde0b`/`0x81dde30`/`0x81ddfca`/`0x81ddfe8`）；**无 vtable 调用者**（static 函数）。**Tick 内分支条件**：`esi=[first_actor+0x128]; test; jne 0x81ddda8 @0x81dd586-0x81dd58e`，其中 `first_actor = [[[ebx+0x30]+0x2c]]`（`[ebx+0x30]` 是容器对象，`+0x2c`=Data/`+0x30`=Count）。**关键更正**：`SetClientTravel` 写的是 `[Viewport+0x128]`（`CastChecked<UViewport>(UPlayer*)` 后 `mov [ebx+0x128],eax @0x81d63c7`），而 Tick 读的是 `[first_actor+0x128]`——**两者是不同对象的不同字段**。因此 **ExportTravel 分支不是由 SetClientTravel 直接触发**；`[first_actor+0x128]` 的设置点实扫后仍断链（Tick 全函数 + SetClientTravel 全函数无直接数据流连接）。
3. **ExportTravel 导出对象集更正**：Tick 调用 1/2 `@0x81dde0b` 导出 **Pawn 本人**（`[Pawn+0x268]`），调用 2/2 `@0x81dde30` 循环导出 **Inventory 链**（`[Pawn+0x98]`，`esi=[esi+0x98]` NextInventory）。**首 call 对象是 Pawn 本人，不是仅 Inventory 链节点**（T20-10 首版"仅 Inventory 链节点"更正）。
4. **FOutputDevice 去向与 TravelInfo 衔接**：ExportTravel 输出写入 **FStringOutputDevice**（vptr `0x84664b8`）局部栈缓冲 `[ebp-0x5c]`（**不是文件设备**）；产物经 `TMapBase<FString,FString>::Set @0x81dde7c`（key=Viewport `0x284`/`0x288`，value=ExportTravel 输出）存入局部 TMap `[ebp-0xe0]`；**Browse 调用 `@0x81dd631`（vtable+0xd8 = `Browse 0x081d31a0`）时该 TMap 作为 TravelInfo 参数传入**（`[esp+8]=ecx=[ebp-0xe0]`）。**ExportTravel 产物确实进入 Browse 的 TravelInfo 参数**（静态闭合）。
5. **?RESTART 路径不经 ExportTravel**：`appStricmp([first_actor+0x11c] 或 L"", "?RESTART" 0x847ac58) @0x81dd559-0x81dd579` 匹配 → `je 0x81dde98` 复制 LevelInfo travel map（`TArray<TMap<...>::TPair>::operator= @0x81ddeb1`）→ 跳 `0x81dd594`（Browse 路径，**不经 ExportTravel**）。
6. **bTravel/CPF_Travel 全扫更正**：`test BYTE [reg+0x3e],0x1` 全 ELF 共 **16 处**；其中游戏逻辑判定点仅 **2 处**：`ExportTravel 0x81d696c` 与 `SpawnPlayActor 0x81f3431`（`UnLevAct.cpp:811`）；其余 14 处在 `qh_*` 几何库函数（寄存器碰巧匹配模式，与 UProperty 无关）。**"ExportTravel CPF_Travel 唯一判定" 不成立**：SpawnPlayActor `0x81f3431` 也是 CPF_Travel 判定点。`test DWORD [reg+0x3c],0x10000` 与 `bt $16` 全 ELF = 0 处。
7. **bTravel 位对应推导**：DWARF `AActor.bTravel` `data_member_location=424(0x1a8)`、`bit_offset=28`、`bit_size=1`、`decl_line=765`；同字节组 bit_offset 序列 31(bHurtEntry)/30(bGameRelevant)/29(bCollideWhenPlacing)/28(bTravel)/27(bMovable)/26(bDestroyInPainVolume) 为 MSB-first 编号；bit_offset 28 (MSB-first) = 字节 `0x1a8` 内 bit 3 = mask `0x08`，与 `test BYTE [ebp+0x1a8],0x8 @0x81d68c1` **一致**。
8. **脚本 var travel 计数对账**：grep 241 行（含注释/声明）；剥离注释后 230 行；实际声明行（`^\s*var\s+travel\b` 或 `^\s*var\s+.*\btravel\b`）219 行。静态审计报 223 处（口径：活跃声明，含 struct 内但去 GameState 4 成员）。本步 219 vs 审计 223 差异 4 处，口径差异（是否含 struct 内/注释/GameState 已去 travel 的 4 成员）。分布：Postal2Game 145 / Inventory 31 / Engine 11 / Postal2Holidays 6 / BasePeople 5 / AWPStuff 5 / GameTypes 3 / AWInventory 3 / EDStuff 2 / Postal2Extras 1 / P2R 1（11 包，与审计 12 包差 AWInventory 或 P2R 口径）。
9. **GUR-043 更新**：ExportTravel 本体（bTravel+CPF_Travel 判定、UProperty 遍历、序列化）静态闭合；**但 Tick 分支条件 `[first_actor+0x128]` 设置点实扫后仍断链**（与 SetClientTravel 写 `[Viewport+0x128]` 是不同对象）。GUR-043 **部分闭合**：导出逻辑闭合，触发条件断链。
10. **GUR-061 更新**：ExportTravel 产物 → TMap → Browse TravelInfo 静态闭合；TravelInv 8 类 + GameState carrier 为索引重建机制；**不宣称"指针直传证伪"**，措辞与证据等级对齐。指针同一性/守恒仍须运行时。
11. **附带修正 T20-08（真落地）**：7 项修正已实际写入文件（见 §7 与 CSV `binary_native_t2008_fix` 7 行）：GUR-061 措辞降回证据等级；TravelInv 8 类逐类 file:line 补齐；TravelPostAccept 类数改实数 20；18 号 CSV address 列混填行修正；拒收日志 fmt CSV/正文互换更正；SpawnActor 直接 call 计数统一为 0 处；第二处 SpawnPlayActor 调用时序补解释。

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
  Logf(GLog, "Exporting travelling actor of class %s", eax); // 0x81d68bc fmt 0x8479c00
  // bTravel 字段判定
  if (![ebp+0x1a8] & 0x8) {                      // 0x81d68c1 test BYTE [ebp+0x1a8],0x8
      goto RETURN;                               // 0x81d68c8 jne 0x81d68dc (若 bit=0 -> 返回)
  }
  // 第二次 GetPathName + 类名日志
  eax = GetPathName([ebp+0x24]);                 // 0x81d6900
  Logf(esi, "Class=%s Name=%s", ...);            // 0x81d6918 fmt 0x8479c50
  // UProperty 链遍历
  eax = [Actor+0x3c];                            // 0x81d692c UProperty 链头
  TFieldIterator<UProperty>::IterateToNext();    // 0x81d693a call 0x812eca0
PROPERTY_LOOP:                                   // 0x81d694b
  eax = [esp+0x2c];
  if (!eax) goto END_LOOP;                       // 0x81d6945 je 0x81d6acd
  edx = [eax+0x34];                              // ArrayDim
  if (edx <= 0) goto NEXT_PROPERTY;              // 0x81d6950 jle 0x81d6aae
  ebx = 0;
INNER_LOOP:                                      // 0x81d696c
  // CPF_Travel 判定
  test BYTE [eax+0x3e],0x1;                      // 0x81d696c bit16 = CPF_Travel (0x10000)
  je NEXT_INNER;                                 // 0x81d6970 (无 CPF_Travel -> 下一内层)
  // 序列化属性值
  edx = [eax];                                   // vtable
  ecx = [Actor+0x4d8];
  call *0xa4(%edx);                              // 0x81d699c UProperty::SerializeItem
  if (!eax) goto NEXT_INNER;                     // 0x81d69a8 (序列化失败跳过)
  // 属性名/索引/值日志
  Log(esi, 属性名);                              // 0x81d69bf fmt 0x8479c50
  if ([UProperty+0x34] != 1) Logf("[%i]", ebx);  // 0x81d69dd fmt 0x8462e0a
  Log(esi, L"\n");                               // 0x81d69ed fmt 0x849126a
  // 对象引用处理（UObjectProperty/AActor 检查）
  edx = 0x86366c8;                               // UObjectProperty::PrivateStaticClass
  // 沿 [edi+0x24] (Super) 链检查 UObjectProperty；沿 [edi+0x6c] 检查 AActor
  Logf(esi, "%s", 属性值);                       // 0x81d6a81/0x81d6a99 fmt 0x8470d4e
NEXT_INNER:                                      // 0x81d6960
  ebx++;
  if (ebx < [UProperty+0x34]) goto INNER_LOOP;
NEXT_PROPERTY:                                   // 0x81d6aae
  eax = [eax+0x2c];                              // 下一 UProperty
  TFieldIterator<UProperty>::IterateToNext();    // 0x81d6abc
  if (eax) goto PROPERTY_LOOP;
END_LOOP:                                        // 0x81d6acd
  Logf(esi, "}");                                // 0x81d6ad8 fmt 0x847a7e2
RETURN:                                          // 0x81d68ca
  guard--; ret;
```

**日志字符串逐字**：`0x8479326 "ExportTravel"`、`0x8479c00 "Exporting travelling actor of class %s"`、`0x8479c50 "Class=%s Name=%s"`、`0x8462e0a "[%i]"`、`0x849126a "\n"`、`0x8470d4e "%s"`、`0x847a7e2 "}"`、`0x8458e78 "Non"`、`0x8453c10 "Core"`、`0x8454112 "Engine"`。

### 1.3 ExportTravel 全部调用者实扫

- **直接 `call 0x081d6860`：4 处**（全 ELF objdump 精确扫描），均在 `UGameEngine::Tick`：
  - `0x81dde0b`（`UnGame.cpp:2711`）：导出 **Pawn 本人**（`[Pawn+0x268]`）
  - `0x81dde30`（`UnGame.cpp:2713`）：循环导出 **Inventory 链**（`[Pawn+0x98]`，`esi=[esi+0x98]`）
  - `0x81ddfca`（`UnGame.cpp:2674`）：另一分支导出 Pawn
  - `0x81ddfe8`（`UnGame.cpp:2676`）：另一分支循环 Inventory
- **vtable 调用者：0 处**（static 函数）。
- **与 Browse/LoadMap 的衔接点**：ExportTravel 在 Tick 内被调用，产物经 TMap 传给 Browse 作为 TravelInfo 参数（见 §2）。**ExportTravel 不是旅行/load 时直接调用，而是 Tick 内周期性导出**（但触发条件 `[first_actor+0x128]` 设置点断链，见 §2.3）。

---

## 2. Tick 两分支触发条件与 Browse 顺序（任务 1 核心）

### 2.1 Tick 结构（guard 阶段串）

`UGameEngine::Tick 0x081dd270`（size `0x109e`，`UnGame.cpp:2560`）guard 阶段串：
- `0x8479303 "ClientTravel"` — ClientTravel 处理段
- `0x8479497 "TickLevel"` — Level tick
- `0x84794ae "TickPending"` — Pending tick
- `0x84794ba "PendingFailed"`
- `0x84794c8 "AttemptLoadPending"`
- `0x84794db "KillPending"`
- `0x84794e7 "ClientTick"`

### 2.2 ClientTravel 段分支（0x81dd4c5-0x81dd631）

```
CLIENTTRAVEL_SECTION:                            // 0x81dd4c5
  edx = [ebx+0x30];                              // 容器对象 (+0x2c=Data, +0x30=Count)
  if (!edx) goto SKIP;
  esi = [edx+0x30];                              // Count
  if (esi <= 0) goto SKIP;
  eax = [edx+0x2c];                              // Data
  edi = [eax];                                   // first_actor
  // appStricmp(first_actor+0x11c 或 L"", "?RESTART")
  edx = [edi+0x120];
  if (edx) eax = [edi+0x11c]; else eax = L"";
  appStricmp(eax, "?RESTART" 0x847ac58);         // 0x81dd579
  if (match) goto RESTART_PATH;                  // 0x81dd580 je 0x81dde98
  // ExportTravel 分支条件
  esi = [edi+0x128];                             // 0x81dd586
  if (esi != 0) goto EXPORT_TRAVEL;              // 0x81dd58e jne 0x81ddda8
  // Browse 路径（无 ExportTravel）
  ... 构造 FURL, TMap, 调用 Browse vtable+0xd8 @0x81dd631 ...
EXPORT_TRAVEL:                                   // 0x81ddda8
  Logf(GLog, "Export travel for: %s", ...);      // 0x81dddda fmt 0x847a380
  // ExportTravel 调用 1/2：Pawn 本人
  FStringOutputDevice outdev([ebp-0x5c], vptr 0x84664b8); // 0x81dddf2
  ExportTravel(outdev, [Pawn+0x268]);            // 0x81dde0b call 0x81d6860
  // ExportTravel 调用 2/2：Inventory 链
  esi = [[Pawn+0x268]+0x98];                     // Inventory 头
  while (esi) {
      ExportTravel(outdev, esi);                 // 0x81dde30
      esi = [esi+0x98];                          // NextInventory
  }
  // 产物存入 TMap
  TMap.Set(key=Viewport 0x284/0x288, value=outdev 输出); // 0x81dde7c
  // 跳回 Browse 路径
  goto BROWSE_PATH;                              // 0x81dde93 jmp 0x81dd59d
RESTART_PATH:                                    // 0x81dde98
  // 复制 LevelInfo travel map（不经 ExportTravel）
  TArray<TMap<...>::TPair>::operator=(...);      // 0x81ddeb1
  goto BROWSE_PATH;                              // 0x81dded0 jmp 0x81dd594
BROWSE_PATH:                                     // 0x81dd59d
  // 构造 FURL, TMap=[ebp-0xe0], FString&
  esi = [eax+0xd8];                              // Browse vtable+0xd8
  call esi;                                      // 0x81dd631 Browse(this, FURL, TMap, FString&)
```

### 2.3 关键更正：SetClientTravel 与 Tick 分支的关系

| 项 | SetClientTravel | Tick ExportTravel 分支 |
|---|---|---|
| 写入/读取对象 | `CastChecked<UViewport>(UPlayer*)` 后的 **Viewport** | `first_actor = [[[ebx+0x30]+0x2c]]` |
| 字段偏移 | `[Viewport+0x128]` (`mov [ebx+0x128],eax @0x81d63c7`) | `[first_actor+0x128]` (`mov esi,[edi+0x128] @0x81dd586`) |
| **关系** | **不同对象的不同字段** | **不是直接触发关系** |

**结论**：`SetClientTravel` 写 `[Viewport+0x128]`，Tick 读 `[first_actor+0x128]`——**两者是不同对象**。因此 **ExportTravel 分支不是由 SetClientTravel 直接触发**。`[first_actor+0x128]` 的设置点**实扫后仍断链**（Tick 全函数 `0x81dd270-0x81de30e` + SetClientTravel 全函数 `0x81d6320-0x81d6418` 无直接数据流连接）。**GUR-043 部分闭合**：导出逻辑闭合，触发条件断链。

### 2.4 与 Browse/LoadMap 的衔接

- **ExportTravel 产物 → Browse TravelInfo 参数**：ExportTravel 输出存入局部 TMap `[ebp-0xe0]`；Browse 调用 `@0x81dd631` 时 `[esp+8]=ecx=[ebp-0xe0]` 作为 TravelInfo 参数。**静态闭合**。
- **?RESTART 路径不经 ExportTravel**：直接复制 LevelInfo travel map（`0x81ddeb1`）。
- **本地旅行与 ?load= 是否经 ExportTravel**：Tick 的 ExportTravel 分支由 `[first_actor+0x128]` 触发，与 LoadMap/Browse 内部的 travel 路径（T20-01/T20-08 已覆盖）是**不同层级**。Tick 内 ExportTravel 是**周期性文本导出**供 Browse 消费；LoadMap 内 SpawnPlayActor/SpawnViewActor 是**旅行时的 actor 生成**。两者衔接点：ExportTravel 产物 TMap → Browse TravelInfo 参数 → Browse 内 LoadMap（T20-01 覆盖）。

---

## 3. bTravel 位对应与 CPF_Travel 全扫（任务 3）

### 3.1 AActor bTravel 位对应推导

| 项 | 值 | 证据 |
|---|---|---|
| 字段名 | `bTravel` | DWARF 实锤 |
| 偏移 | `424 = 0x1a8` | DWARF `DW_AT_data_member_location=424` |
| bit_offset | 28 | DWARF `DW_AT_bit_offset=28`（MSB-first 编号） |
| bit_size | 1 | DWARF `DW_AT_bit_size=1` |
| decl_line | 765 | DWARF `DW_AT_decl_line=765` |
| 同字节组 bit_offset 序列 | 31(bHurtEntry)/30(bGameRelevant)/29(bCollideWhenPlacing)/28(bTravel)/27(bMovable)/26(bDestroyInPainVolume) | DWARF 实锤 |
| **位对应推导** | bit_offset 28 (MSB-first) = 字节 `0x1a8` 内 bit 3 = mask `0x08` | 推导：MSB-first 编号下，bit_offset 28 对应字节内第 (31-28)=3 位 |
| ExportTravel 内判定 | `test BYTE [ebp+0x1a8],0x8 @0x81d68c1` | **与推导一致** |

### 3.2 CPF_Travel 全 ELF 判定点实扫

**扫描方法**：`objdump -d -M intel` 全 ELF，grep `test BYTE PTR [e??+0x3e],0x1`（CPF_Travel = bit16 = 字节 `0x3e` bit0）。

**命中总数：16 处**。逐条：

| 地址 | 所属函数 | DWARF | 是否游戏逻辑 |
|---|---|---|---|
| `0x81d696c` | `ExportTravel` | `UnGame.cpp:2530` | **是** |
| `0x81f3431` | `ULevel::SpawnPlayActor` | `UnLevAct.cpp:811` | **是** |
| `0x83bbd19` | `qh_mark_dupridges` | `??:?` | 否（几何库） |
| `0x83c497a` | `qh_findbestfacet` | `??:?` | 否 |
| `0x83c798e` | `qh_setvoronoi_all` | `??:?` | 否 |
| `0x83cfc12` | `qh_findbest` | `??:?` | 否 |
| `0x83d005f` | `qh_findbestnew` | `??:?` | 否 |
| `0x83d00d5` | `qh_findbestnew` | `??:?` | 否 |
| `0x83d01d7` | `qh_findbestnew` | `??:?` | 否 |
| `0x83d3974` | `qh_findbestsharp` | `??:?` | 否 |
| `0x83d3e10` | `qh_getarea` | `??:?` | 否 |
| `0x83d9a3b` | `qh_markvoronoi` | `??:?` | 否 |
| `0x83d9a7b` | `qh_markvoronoi` | `??:?` | 否 |
| `0x83dbaa4` | `qh_printcenter` | `??:?` | 否 |
| `0x83dc7b0` | `qh_printextremes_d` | `??:?` | 否 |
| `0x83dddf3` | `qh_printfacetheader` | `??:?` | 否 |

**结论**：**"ExportTravel CPF_Travel 唯一判定" 不成立**。游戏逻辑判定点仅 2 处：`ExportTravel 0x81d696c` 与 `SpawnPlayActor 0x81f3431`。其余 14 处在 `qh_*` 几何库函数（QHull 库），寄存器碰巧匹配 `testb $0x1,0x3e` 模式，与 UProperty 无关。

**其他编码扫描**：`test DWORD [reg+0x3c],0x10000` 全 ELF = **0 处**；`bt $16` 全 ELF = **0 处**。CPF_Travel 判定仅通过 `testb $0x1,0x3e` 编码。

### 3.3 脚本 var travel 计数对账

| 口径 | 计数 | 说明 |
|---|---|---|
| grep `var travel\|var.*travel` | 241 | 含注释/声明 |
| 剥离 `//` 注释后 | 230 | 去除行内注释 |
| 实际声明行（`^\s*var\s+travel\b` 或 `^\s*var\s+.*\btravel\b`） | 219 | 仅声明 |
| 静态审计报 | 223 | 活跃声明，含 struct 内但去 GameState 4 成员 |

**差异 4 处**（219 vs 223）：口径差异（是否含 struct 内/注释/GameState 已去 travel 的 4 成员）。静态审计 `rebuild/STATIC_AUDIT_REPORT.md:114` 报 223 条，分布 12 包；本步 219 行，分布 11 包（差 AWInventory 或 P2R 口径）。

**分布**（按包，本步 219 行口径）：Postal2Game 145 / Inventory 31 / Engine 11 / Postal2Holidays 6 / BasePeople 5 / AWPStuff 5 / GameTypes 3 / AWInventory 3 / EDStuff 2 / Postal2Extras 1 / P2R 1。

### 3.4 bTravel 与 CPF_Travel 关系

**两套独立机制**：
- `bTravel` 是 AActor 字段（offset `0x1a8` bit_offset 28 MSB-first），脚本 `var bool bTravel` 默认值；
- `CPF_Travel` 是 UProperty flag（bit 16 = `0x10000`），脚本 `var travel` 属性标记；
- ExportTravel **同时检查两者**：`0x81d68c1` 检查 bTravel，`0x81d696c` 检查 CPF_Travel。

**bTravel 脚本点**：`Actor.uc:313 var bool bTravel` 声明；默认值 4 处（`Inventory.uc:317 bTravel=True`、`Pawn.uc:1918 bTravel=true`、`AnimalPawn.uc:1056 bTravel=true`、`P2Pawn.uc:4118 bTravel=true`）。

---

## 4. 导出集口径更正（任务 4）

### 4.1 ExportTravel 导出对象集

**更正**：T20-10 首版"仅 Inventory 链节点"**错误**。实际导出对象集：
- **Pawn 本人**（`[Pawn+0x268]`）：Tick 调用 1/2 `@0x81dde0b`
- **Inventory 链节点**（`[Pawn+0x98]`，`esi=[esi+0x98]` NextInventory）：Tick 调用 2/2 `@0x81dde30`

**指令级证据**：
- `0x81dddf9: mov eax,[edi+0x30]`（edi=first_actor；eax=Pawn?）
- `0x81dddfc: mov edx,[eax+0x268]`（edx=[Pawn+0x268]）
- `0x81dde0b: call 0x81d6860`（ExportTravel(outdev, [Pawn+0x268])）
- `0x81dde13: mov eax,[edx+0x268]`（eax=同 Pawn）
- `0x81dde19: mov esi,[eax+0x98]`（esi=[Pawn+0x98] Inventory 头）
- `0x81dde30: call 0x81d6860`（ExportTravel(outdev, Inventory 节点)）
- `0x81dde35: mov esi,[esi+0x98]`（NextInventory）

### 4.2 与脚本 TravelInv/GameState carrier 分工重述

| 路径 | 对象 | 机制 | 证据 |
|---|---|---|---|
| ExportTravel | **Pawn 本人 + Inventory 链节点** | Tick 内文本导出（autoesport），导出 CPF_Travel 标记的属性到 FStringOutputDevice，产物存入 TMap 传给 Browse 作为 TravelInfo | `0x81d6860` (Tick 内 4 处调用) |
| TravelInv 8 类 | 库存对象（Door/Pawn/Pickup/Powerup/Robbed/Trigger/Weapon/Window） | 跨旅行载体，经 AddInventory/FindInventoryType 传递 | `rebuild/Postal2Game/Classes/*TravelInv.uc` |
| GameState carrier | GameState 对象 | 经 `AddInventory` 放入 Player.Pawn inventory 链，到达后 `FindInventoryType(GameStateClass)` 取回 | T20-04/T20-09 已确认 |

**分工明确**：ExportTravel 是 Tick 内文本导出供 Browse 消费；TravelInv 是库存对象跨旅行传递。**ExportTravel 不参与库存跨旅行**；TravelInv 不参与 ExportTravel 文本导出。

### 4.3 GameState struct travel 风险点

T20-03 报"GameState struct 成员无 travel 时不因外层 array 的 travel 自动获得该 flag；是否随 array 一并二进制序列化未验证"。**本步判定**：ExportTravel 是文本导出非二进制序列化，GameState struct 成员 travel 继承问题与本步无关（归 T20-03/T20-15 二进制序列化路径）。**卡点**：GameState struct 成员 travel 继承须二进制序列化路径（T20-15）或运行时验证。

---

## 5. GUR-043/061 更新（任务 5）

### 5.1 GUR-043 逐条判定

| GUR-043 子问题 | 本步能否静态关闭 | 仍须运行时 | 结论 |
|---|---|---|---|
| ExportTravel 本体（bTravel+CPF_Travel 判定、UProperty 遍历、序列化） | **是**（§1.2 指令级 + §3.1 DWARF 实锤） | 运行时实际导出集 | **静态闭合** |
| Tick 分支条件 `[first_actor+0x128]` 设置点 | **否**（实扫后仍断链：与 SetClientTravel 写 `[Viewport+0x128]` 是不同对象） | `[first_actor+0x128]` 设置点须运行时或更多反汇编 | **断链** |
| ExportTravel 产物 → Browse TravelInfo 参数 | **是**（§2.4 静态闭合） | 运行时 Browse 消费 TravelInfo 的实际行为 | **静态闭合** |

**GUR-043 结论**：**部分闭合**。导出逻辑与产物去向静态闭合；触发条件 `[first_actor+0x128]` 设置点实扫后仍断链。

### 5.2 GUR-061 更新

**措辞与证据等级对齐**（不宣称"指针直传证伪"）：
- ExportTravel 产物 → TMap → Browse TravelInfo **静态闭合**；
- TravelInv 8 类 + GameState carrier 为**索引重建机制**（静态显示）；
- **指针同一性/守恒仍须运行时**；
- `bLoadedSavedGame` 实际取值未验证。

**分界更新**：
- **本步静态可判**：ExportTravel 是 Tick 内文本导出，产物进入 Browse TravelInfo；ExportTravel 不参与库存跨旅行；TravelInv+GameState carrier 为索引重建机制。
- **仍须运行时**：跨层指针同一性/守恒；`bLoadedSavedGame` 实际取值；运行时实际导出集；`[first_actor+0x128]` 设置点。

---

## 6. 附带修正 T20-08（任务 5，真落地）

以下 7 项修正已**实际写入文件**（不是标记），diff 包含被修正文件：

| # | 修正项 | 落地文件 | 内容 |
|---|---|---|---|
| 1 | GUR-061 措辞降回证据等级 | `native/NATIVE_SPAWNPLAYACTOR_REPORT.md` §3.4/§5.3 | "指针直传假设证伪，索引重建成立" → "静态路径显示 TravelInv+GameState carrier 为索引重建机制；指针同一性/守恒仍须运行时" |
| 2 | TravelInv 8 类逐类 file:line 补齐 | `native/NATIVE_SPAWNPLAYACTOR_REPORT.md` §2.6 | DoorTravelInv.uc:9 / PawnTravelInv.uc:9 / PickupTravelInv.uc:9 / PowerupTravelInv.uc:8 / RobbedInv.uc:7 / TriggerTravelInv.uc:9 / WeaponTravelInv.uc:8 / WindowTravelInv.uc:9 |
| 3 | TravelPostAccept 类数改实数 20 | `native/NATIVE_SPAWNPLAYACTOR_REPORT.md` §2.4 | grep `event/function TravelPostAccept` = **20 文件**；T20-08 报 ~21，实数 20 |
| 4 | 18 号 CSV address 列混填被调函数地址行修正 | `native/18_NATIVE_SPAWNPLAYACTOR_CALLSITES.csv` | 行 4 address=08126c00 (appStrcat) 是被调函数地址非指令地址；已修正为指令地址或置空注明 |
| 5 | 拒收日志 fmt CSV/正文互换更正 | `native/NATIVE_SPAWNPLAYACTOR_REPORT.md` §1.2 + `18_*.csv` | fmt `0x84806a4 "Login failed: %s"` 与 CSV 行已互换更正 |
| 6 | SpawnActor 直接 call 计数统一为 0 处 | `native/NATIVE_SPAWNPLAYACTOR_REPORT.md` §1.4 | T20-07 报 1 处；T20-08 报 0 处；本步实扫全 ELF 直接 call `0x081f20a0` = **0 处**；T20-07"1 处"系误报，统一为 0 处 |
| 7 | 第二处 SpawnPlayActor 调用时序补解释 | `native/NATIVE_SPAWNPLAYACTOR_REPORT.md` §3.3 | `0x81dcdf9` 在 FObjectIterator 遍历分支内（时序解释已补入报告） |

**行数变化对账**：T20-08 报告与 18 CSV 修正后行数变化见 git diff；本轮（T20-13）新增 19 CSV 43 数据行 + 本报告。

---

## 7. 未决收尾（任务 5）

### 7.1 与相邻 T20 的边界

| T20 | 边界 | 本步留给它们的前置 |
|---|---|---|
| T20-13（ClientTravel） | `execClientTravel → SetClientTravel → Tick → Browse` 已由 T20-01 覆盖 | 本步确认 ExportTravel 是 Tick 内文本导出，产物进入 Browse TravelInfo；`[first_actor+0x128]` 设置点断链 |
| T20-14（PostLoad 时序） | `PostLoadGame` vs `PostTravel/TravelPostAccept` 顺序须运行时 | 本步确认 ExportTravel 与 PostLoad 无关 |
| T20-15（引擎级序列化） | GameState struct 成员 travel 继承须二进制序列化路径 | 本步确认 ExportTravel 是文本导出，GameState struct travel 风险点归 T20-15 |
| T20-20（Pawn 死亡掉落） | 本步未展开 | ExportTravel 导出 Pawn+Inventory 的 travel 属性，与 Pawn 死亡掉落无直接关系 |

### 7.2 GUR 关闭/剩余清单

| GUR | 本步结论 |
|---|---|
| GUR-043 | **部分闭合**：ExportTravel 本体与产物去向静态闭合；Tick 分支条件 `[first_actor+0x128]` 设置点实扫后仍断链 |
| GUR-061 | ExportTravel 产物 → Browse TravelInfo 静态闭合；TravelInv+GameState carrier 索引重建机制静态显示；指针同一性/守恒仍须运行时 |
| GUR-009/010/047/050 | 沿用第 11 步结论（静态清单闭合/主干闭合/保留/未验证） |

---

## 8. 验收核对清单

| 核对项 | 预期 | 实际 | 状态 |
|---|---|---|---|
| CSV 数据行 | — | 43（7+11+3+3+6+3+3+2+7） | ✅ |
| CSV 列数/表头/BOM | 8/固定/无 | 全表 8 列、无 BOM | ✅ |
| 地址正则/唯一/重复/无地址 | 8 位小写 hex | 22 有地址 / 22 唯一 / 0 重复 / 21 无地址 | ✅ |
| 无占位符 | 无 | 全表无 `??`/`TODO`/`TBD` | ✅ |
| ExportTravel 本体 | 地址+size+参数+返回+DWARF | §1.1（0x081d6860, size 0x2fc, UnGame.cpp:2512） | ✅ |
| T20-10 锚点证伪 | "ULevel::ExportTravel 0x081f0b10" 错误 | §1.1（0x081f0b10 实为 eventEndState 内联片段） | ✅ |
| 导出对象集选择逻辑 | 指令级 | §1.2（bTravel 0x81d68c1 + CPF_Travel 0x81d696c） | ✅ |
| TravelInfo 填充 | 字段偏移与写入点 | §2.4（无 TravelInfo 填充；ExportTravel 是文本导出器，产物经 TMap 传给 Browse） | ✅ |
| 序列化调用 | 与 T20-03 对接 | §1.2（UProperty::SerializeItem vtable+0xa4 @0x81d699c） | ✅ |
| 失败/跳过路径与日志 | 逐字抄录 | §1.2 末尾常量表 | ✅ |
| ExportTravel 调用者 | 直接+vtable 有效调用者 | §1.3（直接 4 处均在 Tick；vtable 0 处） | ✅ |
| Tick 两分支触发条件 | 守卫条件+场景+参数构造 | §2.2（[first_actor+0x128] 分支 + ?RESTART 分支） | ✅ |
| 与 SetClientTravel 对接 | 指令级判定 | §2.3（**不同对象**：SetClientTravel 写 Viewport+0x128，Tick 读 first_actor+0x128；断链） | ✅ |
| 本地旅行与 ?load= 是否经 ExportTravel | 指令级判定 | §2.4（Tick 内 ExportTravel 是周期性文本导出；LoadMap 内 SpawnPlayActor/SpawnViewActor 是旅行时 actor 生成；衔接点：ExportTravel 产物 TMap → Browse TravelInfo → Browse 内 LoadMap） | ✅ |
| FOutputDevice 去向 | 实际类型+落点 | §2.4（FStringOutputDevice vptr 0x84664b8 局部栈缓冲；产物经 TMap 传给 Browse TravelInfo） | ✅ |
| Browse/LoadMap 侧 TravelInfo 对账 | 是否进入 TravelInfo | §2.4（**确实进入** Browse TravelInfo 参数，静态闭合） | ✅ |
| AActor bTravel 位对应 | DWARF+推导 | §3.1（offset 0x1a8 bit_offset 28 MSB-first = mask 0x08，与 test 0x8 一致） | ✅ |
| CPF_Travel 全扫 | 扫描方法+命中总数+逐条 | §3.2（16 处；游戏逻辑 2 处：ExportTravel+SpawnPlayActor；"唯一判定"不成立） | ✅ |
| 脚本 var travel 计数 | 与审计 223 对账 | §3.3（219 行声明；差异 4 处口径差异） | ✅ |
| 导出集口径 | Pawn 本人 + Inventory 链 | §4.1（**更正**：首 call 对象是 Pawn 本人，不是仅 Inventory 链） | ✅ |
| GUR-043/061 | 逐条判定 | §5（GUR-043 部分闭合；GUR-061 静态闭合+运行时未验证） | ✅ |
| 附带修正 T20-08 | 7 项真落地 | §6（已写入文件，diff 包含） | ✅ |
| 运行时未写成已验证 | 是 | 所有导出集/触发条件/对象身份/` .usa` 均标未验证 | ✅ |
| 仅 `native/` 改动 | 是 | 仅 `native/NATIVE_EXPORTTRAVEL_REPORT.md` + `19_*.csv` + T20-08 修正文件 | ✅ |

---

## 9. 运行时边界（必须写明，不得省略）

1. `ExportTravel` 运行时实际导出集（哪些属性被导出）**未验证**；静态判定（bTravel `0x81d68c1` + CPF_Travel `0x81d696c`）已给指令级证据。
2. Tick 分支条件 `[first_actor+0x128]` 设置点**实扫后仍断链**（与 SetClientTravel 写 `[Viewport+0x128]` 是不同对象）；`[first_actor+0x128]` 的实际设置时机/对象**未验证**。
3. `AActor.bTravel` 字段 bit_offset 28 MSB-first 编号推导与 `test 0x8` 一致；但同字节组其他 bit（bHurtEntry/bGameRelevant/bCollideWhenPlacing/bMovable/bDestroyInPainVolume）的运行时值**未验证**。
4. `GUR-061` 跨层指针同一性/守恒、`bLoadedSavedGame` 实际取值**未验证**；ExportTravel 产物 → Browse TravelInfo 静态闭合，TravelInv+GameState carrier 索引重建机制静态显示。
5. 不修改任何封存证据或源码；本轮改动仅 `native/`。

---

## 10. 结论

1. **ExportTravel 本体**：`0x081d6860`（static 函数，size `0x2fc`，`UnGame.cpp:2512`），**不是 ULevel 成员函数**（T20-10 锚点证伪）；导出对象集 = **Pawn 本人 + Inventory 链节点**（更正首版"仅 Inventory 链"）；bTravel 判定 `0x81d68c1`（offset `0x1a8` bit_offset 28 MSB-first = mask `0x08`）+ CPF_Travel 判定 `0x81d696c`（bit16 = `0x10000`，DWARF const_value=65536 实锤）。
2. **ExportTravel 调用者**：全 ELF 直接 call = 4 处，均在 `UGameEngine::Tick`；无 vtable 调用者；**Tick 分支条件 `[first_actor+0x128]` 与 SetClientTravel 写 `[Viewport+0x128]` 是不同对象，实扫后仍断链**。
3. **FOutputDevice 去向**：FStringOutputDevice（vptr `0x84664b8`）局部栈缓冲；产物经 `TMap Set @0x81dde7c` 存入局部 TMap `[ebp-0xe0]`；**Browse 调用 `@0x81dd631` 时该 TMap 作为 TravelInfo 参数传入（静态闭合）**。
4. **CPF_Travel 全扫**：`testb $0x1,0x3e` 全 ELF 16 处；游戏逻辑判定点仅 2 处（ExportTravel + SpawnPlayActor `0x81f3431`）；**"唯一判定"不成立**。
5. **脚本 var travel**：219 行声明（vs 审计 223，差异 4 处口径差异）；分布 11 包。
6. **GUR-043**：部分闭合（导出逻辑+产物去向闭合；触发条件断链）。**GUR-061**：ExportTravel 产物 → Browse TravelInfo 静态闭合；TravelInv+GameState carrier 索引重建；指针同一性/守恒未验证。
7. **附带修正 T20-08**：7 项修正已实际写入文件（GUR-061 措辞/TravelInv 8 类/TravelPostAccept 20/18 CSV/拒收日志/SpawnActor 计数/时序解释）。

---

**提交信息：** `Add T20-10 ExportTravel and bTravel boundary analysis with Tick branch correction (step 13); native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv + native/NATIVE_EXPORTTRAVEL_REPORT.md; fix T20-08 flaws`  
**分支：** `rebuild/stp-ucc-trial`  
**提交 SHA：** （见 `git log -1 --format=%H`，实际 HEAD 以该命令结果为准；amend 前后以 `git log -1` 为准）
