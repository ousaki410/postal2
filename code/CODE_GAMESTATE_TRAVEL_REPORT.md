# 代码层第 2 步 — `GameState.travel` 与序列化/旅行/存档语义等价分析（CODE_GAMESTATE_TRAVEL_REPORT）

**日期**：2026-12-24  
**工程根**：`/home/ou/Projects/postal_rebuilt`  
**基线**：fork `ousaki410/postal2` 分支 `rebuild/stp-ucc-trial`，HEAD `a6498bc156916b17f85df2f11211de494a899bae`（第 1 步封存，工作树干净）  
**分析对象**：`game/POSTAL 2/System/postal2-bin`（ELF32 i386，未 strip，含 `debug_info`，BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`）、`game/POSTAL 2/System/Postal2Game.u`、`game/POSTAL 2/System/Core.u`、`rebuild/` 与 `ref/v1407-kizoky/` 全树 `.uc`  
**只读边界**：本步仅新增 `code/CODE_GAMESTATE_TRAVEL_REPORT.md` 与 `code/gamestate_travel_serialization_callsites.csv`；未修改 `game/`、`ref/`、`rebuild/`、`native/`、`runtime/` 及第 1 步封存报告/CSV；未读/写 `.usa`、未启动游戏、无运行时实测。  
**伴随 CSV**：`code/gamestate_travel_serialization_callsites.csv`（109 数据行，10 列；详见 §9）。  
**证据等级**（仅四种）：`符号表实锤`（nm 符号/地址、DWARF 字段与行号、vtable 内容、`.rodata` 硬编码名表、包字节按 DWARF 布局逐字节解码、全 `.text` 指令扫描计数）、`反汇编推断`（指令与控制流语义推导）、`脚本实锤（file:line）`（逐行源码与 diff 扫描）、`未验证`（需运行时/UCC 编译/实测才能闭合）。

---

## 0. 结论速览（三项必答判定）

| 题眼 | 判定 | 决定性证据（每条 `地址 | 指令要点`） | 等级 |
|---|---|---|---|
| **① 旅行导出是否改变** | **不改变（语义等价）**。`ExportTravel` 只测顶层属性 `CPF_Travel`；外层 `GameStateVariables`（ArrayProperty）带 `CPF_Travel` 即**整个 array 连带所有 struct 元素一起文本导出**，不对元素 struct 成员逐成员过滤。成员 `travel` 只影响 `UProperty::PropertyFlags@0x3c` bit16，而 `UArrayProperty::ExportTextItem` / `UStructProperty::ExportTextItem` 均不查该位（后者仅以 `UProperty::Port()` 过滤 Native/Transient 及 `Name!=0x2a5`）。另一处属性 Travel 检查 `SpawnPlayActor` 同样只看顶层属性。 | `0x081d68c1 test BYTE PTR [ebp+0x1a8],0x8` actor bTravel；`0x081d696c test BYTE PTR [eax+0x3e],0x1` 顶层 Travel；`0x081d699c call [edx+0xa4]` `UProperty::ExportText`；`0x08164a63 call eax` Inner ExportTextItem；`0x0816a205 call [edx+0xb4]` 仅 `UProperty::Port()`；`0x08163908 test [edx+0x3c],0x3000` | 反汇编推断 + 符号表实锤 |
| **② 存档保存是否改变** | **不改变（语义等价）**。`SaveGame→SavePackage→UObject::Serialize→UStruct::SerializeTaggedProperties→FPropertyTag::SerializeTaggedProperty→UArrayProperty::SerializeItem→UStructProperty::SerializeItem` 全链**不检查 `CPF_Travel`**；保存过滤只有 `CPF_Native(0x1000)`、`CPF_Transient(0x2000)&ArIsPersistent`、`CPF_Deprecated(0x20000000)&ArIsSaving` 与默认值 `Identical` 比较。外层 array 的成员逐元素序列化，struct 成员按 tagged property 全量写入。 | `0x0815d83f call [edx+0x34]` Serialize；`0x08153531 call [edx+0x8c]` `SerializeTaggedProperties`；`0x0812b2d7 test dh,0x10` / `0x0812b2e0 test dh,0x20` / `0x0812b2f0 and edx,0x20000000`；`0x0812b5a0 call [eax+0x94]`；`0x081664b6 call ebp` Inner SerializeItem；`0x081662b7 call [eax+0x8c]` struct tagged | 反汇编推断 + 符号表实锤 |
| **③ 读档恢复是否改变** | **不改变（语义等价）**。加载侧 `ULinkerLoad::Preload→UObject::Serialize→UStruct::SerializeTaggedProperties` 按 `FPropertyTag.Name` 匹配 `Class->PropertyLink`、按 `tag.Type/ArrayIndex/ItemName` 校验类型，并仅按 Native/Transient/Deprecated 过滤；成员 `PropertyFlags` 缺失 bit16 不影响任何读入条件。 | `0x08175880 call [eax+0x34]` Preload→Serialize；`0x0812add3 call 0x812cf80` 读 tag；`0x0812ae03 cmp eax,[ebx+0x20]` 名匹配；`0x0812ae62 call [eax+0xb8]` GetID 类型兼容；`0x0812b0a1 test ah,0x10`；`0x0812b6c7 test ah,0x20`；`0x0812b6d7 test eax,0x20000000`；`0x0812b71a call 0x812d2f0` | 反汇编推断 + 符号表实锤 |

**包内 flag 实查（`Postal2Game.u`）**：外层 `GameState.GameStateVariables`（ArrayProperty，offset 275635/size 98）`PropertyFlags=0x02410000` = `CPF_Travel|CPF_NeedCtorLink|CPF_CommentString`；其 Inner StructProperty（offset 798216/size 14）`0x00400000`（无 Travel）；`DynamicGameStateVariable` 四成员 `VarName`(352060)/`Value`(345437)/`sValue`(390469)/`bDayOnly`(443772) 分别为 `0x02010000`/`0x02010000`/`0x02410000`/`0x02010000`，**四者均带 `CPF_Travel|CPF_CommentString`**（sValue 另有 NeedCtorLink）。rebuild 去掉源码 travel 后预计仅清掉这四成员的 bit16，外层 array Travel 不变。  
**全树 struct 成员普查**：`rebuild/` 2331 个 `.uc` **0 处** struct 成员 `travel`；`ref/v1407-kizoky/` 2324 个 `.uc` **4 处**，仅 `Postal2Game/Classes/GameState.uc:528-531` 的 `VarName`/`Value`/`sValue`/`bDayOnly`；两树 `GameState.uc` `diff -u` 仅这 4 行，外层 `GameState.uc:555` `var travel array<DynamicGameStateVariable> GameStateVariables;` 两树均保留。**rebuild 改动仅此一处**，动机为 usagi 0.7.0 不接受 struct 成员 `var travel`（`rebuild/ERROR_FIX_REPORT.md:189-232`）。  
**仍断链/未验证**：本步为纯静态反汇编与包字节分析，**无 UCC 编译、无运行时读写档/旅行实测**；上述三项是“去除成员 `CPF_Travel` 不改变这三条原生代码路径的判定条件”的静态语义等价，不等于运行时端到端往返已验证。其他边界见 §8。

---

## 1. 关键结构、类型码与扫描范围

### 1.1 _layout 与 flag（DWARF/gdb 实锤）

- `UObject`（size `0x28`）：`Index@0x4`、`StateFrame@0xc`、`_Linker@0x10`、`Outer@0x18`、`ObjectFlags@0x1c`、`Name@0x20`、`Class@0x24`。
- `UField`（继 `UObject`）：`SuperField@0x28`、`Next@0x2c`、`HashNext@0x30`；`UStruct`：`Children@0x3c`、`PropertiesSize@0x40`、`PropertyLink@0x64`；`UClass`：`Defaults@0x4d8`。
- `UProperty`（size `0x6c`）：`ArrayDim@0x34`、`ElementSize@0x38`、`PropertyFlags@0x3c`、`Category@0x40`、`Offset@0x48`、`PropertyLinkNext@0x4c`；`UArrayProperty::Inner@0x6c`、`UStructProperty::Struct@0x6c`、`UBoolProperty::BitMask@0x6c`。
- `FPropertyTag`（size `0x14`）：`Type BYTE@0`、`Info BYTE@1`、`Name FName@4`、`ItemName FName@8`、`Size INT@0xc`、`ArrayIndex INT@0x10`。
- `FArchive`（size `0x3c`）：`ArVer@0x4`、`ArIsLoading@0x10`、`ArIsSaving@0x14`、`ArIsTrans@0x18`、`ArIsPersistent@0x1c`。`ULinkerSave` 与 `ULinkerLoad` 的 FArchive 次基类均位于 `+0xa4`。
- `EPropertyFlags`（gdb `ptype` 精确值）：`CPF_Native=0x1000`、`CPF_Transient=0x2000`、`CPF_CommentString=0x2000000`、`CPF_Deprecated=0x20000000`、**`CPF_Travel=0x10000`**（bit16，即 `test BYTE PTR [prop+0x3e],0x1`）。
- vtable 槽（符号表实锤，`vptr = vtable_symbol+8`）：`UObject vtable 0x8463c00 +0x34 = 0x8153250 UObject::Serialize`；`UClass vtable 0x8457d20 +0x88=0x812aac0 SerializeBin`、`+0x8c=0x812ad40 SerializeTaggedProperties`、`+0x74=0x81283e0 UClass::Bind`；`UProperty +0x88=Identical`、`+0x94=SerializeItem`、`+0x9c=ExportTextItem`、`+0xa4=ExportText`、`+0xb4=UProperty::Port`、`+0xb8=UProperty::GetID`；`ULinkerLoad vtable 0x8467628 +0x6c=0x8175710 ULinkerLoad::Preload`，次 FArchive vptr `0x84676c0`。

### 1.2 `FPropertyTag.Type` 与 `UProperty::GetID` 的精确对应（本步新闭合）

此前悬置的“tag.Type 0x9/0xa 究竟代表什么”由 `FName::StaticInit 0x0814c4b0` 硬编码全局名表闭合：

| FName 索引 | 名称 | StaticInit 调用点 | 用途 |
|---:|---|---|---|
| 0 | None | `0x0814c523` | 空 tag.Name 终止 tagged 循环 |
| 1 / 2 / 3 / 4 | ByteProperty / IntProperty / BoolProperty / FloatProperty | `0x0814c54f` / `57b` / `5a7` / `5d3` | tag.Type 低 4 位 |
| 5 / 6 / 7 / 8 | ObjectProperty / NameProperty / StringProperty / ClassProperty | `0x0814c5ff` / `62b` / `657` / `683` | ClassProperty 特例 `UClassProperty::GetID` 返回 5 |
| **9** | **ArrayProperty** | `0x0814c6af` | `SerializeTaggedProperties` 加载分支 `0x0812ae23 cmp BYTE PTR [esp+0x3c],0x9` |
| **10 (0xa)** | **StructProperty** | `0x0814c6db` | 加载分支 `0x0812b093 cmp BYTE PTR [esp+0x3c],0xa` + `ItemName` 校验 |
| 11 / 12 / 13 / 14 / 15 | VectorProperty / RotatorProperty / StrProperty / MapProperty / FixedArrayProperty | `0x0814c707` / `733` / `75f` / `78b` / `7b7` | 13=StrProperty 见 `0x0812af93` |

- `UProperty::GetID 0x08163920`：`mov eax,[esp+4]; mov eax,[eax+0x24]; mov eax,[eax+0x20]; ret` → 返回 `Class->Name.Index`（全局 FName 索引）；`UClassProperty::GetID 0x0816a8f0` 覆写为 `mov eax,0x5; ret`。
- 保存侧 `UStruct::SerializeTaggedProperties @0x0812b379 / @0x0812b388` 两次调 `[prop vtable+0xb8]` 分别写 `tag.Type` 与 `tag.Info` 低 4 位；加载侧 `operator<<(FArchive&,FPropertyTag&) 0x0812cf80` 在 `0x0812d02a` 由 `tag.Info & 0xf` 还原 `tag.Type`（`0x0812d035 cmp al,0xa` 决定是否读 `ItemName FName` @`0x0812d13c`）。
- 交叉校验：`ULinkerLoad::CreateExport 0x08178c68..7b` 以全局 FName 索引 `0xa2 Camera` / `0xa3 PlayerInput` 返回 0，与 StaticInit 解码结果一致（`0xa2=Camera`、`0xa3=PlayerInput`），说明硬编码表即运行时全局 FName 前段。

### 1.3 全 `.text` `CPF_Travel` 判定穷尽扫描

扫描范围：`objdump -d -M intel` 全 `.text` 输出 `/tmp/opencode/p2bin_full.asm`（约 55MB；含 `.init` 至最后一个函数），脚本正则逐行匹配。

| 扫描模式 | 命中 | 分类与结论 |
|---|---:|---|
| `test BYTE PTR [reg+0x3e],0x1`（CPF_Travel bit16） | **18** | 属性 flag 仅 **2 处**：`0x081d696c ExportTravel`、`0x081f3431 ULevel::SpawnPlayActor`（URL 选项覆盖 travel 顶层属性）；其余 16 处均在 `0x83c..0x83d` 的 `qh_*`（Qhull）函数内，与 UProperty 无关。**序列化/保存/加载函数 0 处**。 |
| 字面量 `0x10000`（含立即数与位移，78 次出现 / 46 指令行） | 46 行 | 序列化相关唯一命中 `0x0812b502 cmp eax,0x10000` 位于 `UStruct::SerializeTaggedProperties`，操作数为 `FPropertyTag::Size`（分桶 `1/2/4/0xc/0x10/0xff/0x10000 → 0x10/0x20/0x30/0x40/0x50/0x60/0x70`），**不是 CPF_Travel**；其余为 `FArchiveSaveTagExports`/`Imports` OR 对象 flags `0x10000`、`ULinkerCtor` flags、渲染/数学常量等。 |

因此：目标二进制中除 `ExportTravel` 与 `SpawnPlayActor` 的顶层属性遍历外，**没有任何代码读取 struct 成员的 `CPF_Travel` 位**。

---

## 2. 旅行导出路径：`ExportTravel 0x081d6860`

`addr2line`：`Engine/Src/UnGame.cpp:2512`（`_ZL12ExportTravelR13FOutputDeviceP6AActor`）。Tick 中 4 处调用点见封存 `native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv`；本步聚焦函数内部。

```
0x081d6860  ExportTravel(FOutputDevice& Out=esi, AActor* Actor=ebp)
0x081d68a3  call UObject::GetPathName(Actor->Outer)      // 日志
0x081d68c1  test BYTE PTR [ebp+0x1a8],0x8              // AActor bTravel bit3；0 -> 0x81d68ca 直接 ret
0x081d692c  mov eax,[eax+0x3c]                            // Class->Children (UProperty 顶层链)
0x081d693a  call TFieldIterator<UProperty>::IterateToNext (0x812eca0)
0x081d694b  mov edx,[eax+0x34]                            // ArrayDim
0x081d696c  test BYTE PTR [eax+0x3e],0x1                // 唯一 CPF_Travel 检查（顶层属性）
0x081d6970  je 0x081d6960                                // 无 Travel -> 下一顶层属性
0x081d699c  call DWORD PTR [edx+0xa4]                    // UProperty::ExportText(整项 ArrayProperty)
0x081d69bf / 0x081d69ed / 0x081d6a81 / 0x081d6a99   // 输出属性名与 '(', ')', ',' 等文本
0x081d6aa2  add ebx,1; cmp [eax+0x34],ebx; jg 0x081d696c  // 只推进顶层属性链
0x081d6abc  call TFieldIterator<UProperty>::IterateToNext
```

**逐跳含 array/struct 语义**：

1. `UProperty::ExportText 0x081637b0`（`Core/Src/UnProp.cpp:199`）：`0x081637fc call [vtable+0x88]` 调 `Identical`（对比 CDO 默认值决定是否输出），`0x08163855 call [vtable+0x9c]` 调子类 `ExportTextItem`；**无 Travel 判定**。
2. `UArrayProperty::ExportTextItem 0x081649a0`（`UnProp.cpp:1329`）：`0x081649dd mov eax,[eax+0x6c]` 取 `Inner`（UStructProperty）；`0x081649eb mov esi,[edi+0x4]` 取 `FArray.Num`；`0x08164a63 call eax` = `Inner vtable+0x9c ExportTextItem` 逐元素调用。**入口起就没有 prop flag 分支**。
3. `UStructProperty::ExportTextItem 0x0816a180`（`UnProp.cpp:1764`）：`0x0816a1c2 mov eax,[eax+0x6c]` 取 `Struct`；以 `Struct->Children` 构造 `TFieldIterator`；`0x0816a205 call [edx+0xb4]` 调 `UProperty::Port()`；`0x0816a2a3 call [edx+0xa4]` 对每个通过 Port 的成员调 `UProperty::ExportText`。
4. `UProperty::Port 0x081638e0`（`UnProp.cpp:248`）：`0x08163908 test DWORD PTR [edx+0x3c],0x3000` 仅排除 `CPF_Native|CPF_Transient`，另 `[prop+0x20]==0x2a5` 判定；**不测试 `0x10000`**。

**判定**：外层 array 带 Travel ⇒ 整个 array（含每个 `DynamicGameStateVariable` 的全部通过 `Port()` 的成员）随旅行文本带走；去掉 4 个 struct 成员的 `travel` **不改变旅行导出**。  
**补充**：第二处属性级 Travel 检查 `ULevel::SpawnPlayActor 0x081f3431 test BYTE PTR [ebx+0x3e],0x1` + `0x081f3453 appStricmp(URL 选项, 属性名)` + `0x081f3467 cmp eax,[ebx+0x34]` 同样只遍历顶层 `Class->Children`，用于 URL 覆盖 travel 属性，不涉及 struct 成员。

---

## 3. 保存路径：`SaveGame → SavePackage → Serialize → SerializeItem`

### 3.1 `SaveGame` 与 `SavePackage` 主干

| 跳 | 地址 | 指令要点 | 等级 |
|---|---|---|---|
| `UGameEngine::SaveGame` | `0x081d6420` (`UnGame.cpp:2809`) | 前置 `FindFunctionChecked`/`ProcessEvent` 调 `PreSaveGame`、`ULevel::GetLevelInfo` 置存档类型；`0x081d65e5 call 0x815c020 UObject::SavePackage` | 反汇编推断 |
| `UObject::SavePackage` | `0x0815c020` (`UnObj.cpp:2815`) | `0x0815c3f0 call 0x8177510 ULinkerSave::ULinkerSave`；`0x0815ca4c add esi,0xa4` + `0x0815ca5f mov [ebp-0x2a0],esi` 存 FArchive*(ArVer=0x76, ArIsSaving=1, ArIsLoading=0, ArIsTrans=0, ArIsPersistent=1) | 反汇编推断 |
| 导出对象循环 | `0x0815d6f8` (`UnObj.cpp:3100`) | `mov ebx,[eax+0x84]`（ULinkerSave::Exports.Data），步长 `0x24`；`0x0815d70c mov eax,[ebx+0x1c]` 取 `FObjectExport._Object`；`0x0815d824 call [vptr+0x80]` Tell；**`0x0815d83f call DWORD PTR [edx+0x34]` = `obj->Serialize(&linker[+0xa4])`**；`0x0815d85f` 写 SerialSize | 反汇编推断 |
| 探针 archive | `0x0815c51e` / `0x0815c857` | `FArchiveSaveTagExports`/`FArchiveSaveTagImports`/`FArchiveFindCulprit` 仅调 `[vptr+0x34]` 做依赖探针；其 OR `0x10000` 为 object flags，非 CPF_Travel | 反汇编推断 |

`SaveGame` 与 `SavePackage` 全文均无 `test [prop+0x3e],0x1`。

### 3.2 `UObject::Serialize` 分发与 tagged 条件

`UObject::Serialize 0x08153250`（`Core/Src/UnObj.cpp:517`，`esi=Obj`, `ebx=FArchive*`）：
- `0x081532a5 call [eax+0x14]`：Class 非 `UObject::PrivateStaticClass` 时 `Ar.Preload(Class)`。
- `0x08153488 mov edi,DWORD PTR [ebx+0x10]`（`ArIsLoading`）→ 非零且 `ArIsTrans==0`（`0x081534e0` 链）→ `0x08153531 call DWORD PTR [edx+0x8c]` = `Class::SerializeTaggedProperties(Ar, Obj, Class)`；`0x081534e0` 链同时处理 `ArIsSaving!=0 && ArIsTrans==0` 走同一路；否则 `0x081534af call [edx+0x88]` = `SerializeBin`。
- 保存包 ArIsSaving=1、ArIsTrans=0 ⇒ 进入 tagged 路径。`AActor::Serialize 0x0818bde0` 仅 `0x0818be11 call UObject::Serialize` 后再调 `[vptr+0x74]`，无属性 flag 逻辑。

### 3.3 `UStruct::SerializeTaggedProperties 0x0812ad40` 保存分支逐指令

`addr2line` 把保存 branch 的三个 flag 测试定位到 `Core/Inc/UnType.h:86 / :85 / :86`（`UProperty::ShouldSerializeValue(FArchive&) const` 内联）：

| 地址 | 指令 | 语义 | Travel？ |
|---|---|---|---|
| `0x0812b2d4` | `mov edx,DWORD PTR [eax+0x3c]` | 读取**当前属性自身** `PropertyFlags` | — |
| `0x0812b2d7` | `test dh,0x10` | `CPF_Native(0x1000)` → 跳过 (`0x812b5c0`) | 否 |
| `0x0812b2e0` | `test dh,0x20` + `mov esi,[ebp+0x1c]` | `CPF_Transient(0x2000)` 且 `ArIsPersistent` → 跳过 | 否 |
| `0x0812b2f0` | `and edx,0x20000000` + `test [ebp+0x14]` | `CPF_Deprecated` 且 `ArIsSaving` → 跳过 | 否 |
| `0x0812b303..368` | `ArrayDim` 循环 + `call ecx` (`[prop vtable+0x88] Identical`) | 仅跳过与 CDO 默认值相同的数组元素 | 否 |
| `0x0812b379 / 388` | `call [eax+0xb8]` ×2 → `BYTE PTR [esp+0x3c] / [esp+0x3d]` | `GetID()` 写 `tag.Type` 与 `tag.Info` 低 4 位 | 否 |
| `0x0812b3b0` | `call 0x812e690 CastChecked<UStructProperty>` → `[+0x6c]+0x20` | 写 `tag.ItemName = Struct->Name.Index` | 否 |
| `0x0812b4aa` | `call [eax+0x94]`（`FArchiveCountSize`，栈 vptr `0x8457a88`） | 计算 `tag.Size` | 否 |
| `0x0812b502` | `cmp eax,0x10000` → `cmovg edx,0x70` | **`tag.Size` 分桶到 `Info` 高 nibble，不是 CPF_Travel** | 否 |
| `0x0812b539 / 549` | `or [esp+0x3d],0x80`; `call 0x812cf80` | bool/ArrayIndex 符号位 + 写 FPropertyTag | 否 |
| `0x0812b5a0` | `call DWORD PTR [eax+0x94]` | 正式 archive 调 `prop->SerializeItem(Ar, Data, Index, 0)` | 否 |

`FPropertyTag::SerializeTaggedProperty 0x0812d2f0`（`UnClass.cpp:185`）：普通属性 `0x0812d346 call [eax+0x94]` 直接 `SerializeItem`；bool 分支 `0x0812d360` 用 `UBoolProperty::BitMask@+0x6c` 与 `tag.Info` 符号位；**全函数无 Travel 判定**。

### 3.4 容器逐元素序列化

- `UArrayProperty::SerializeItem 0x08166430`（`UnProp.cpp:1286`）：`0x0816645f call 0x8153010` 经 `FCompactIndex` 读写数组长度；`0x0816648d mov edi,[eax+0x6c]` 取 `Inner`、`0x081648b..8d` 载 `Inner vtable+0x94` 到 `ebp`；`0x081664b6 call ebp` 对 `[0 .. Num)` 每元素调用 `Inner->SerializeItem(Ar, ElementPtr, 0, 0)`，步进 `Inner->ElementSize([Inner+0x38])`；保存时 `0x081664d0` 为 loading 分支，不进入。**无 flag 参数，无 CPF_Travel 检查**。
- `UStructProperty::SerializeItem 0x08166230`（`UnProp.cpp:1662`）：`0x08166247 cmp [ebx+0x4],0x75`；`ArVer<=0x75` 或 `Struct->Name.Index` 属于 0x57..0x58 / 0x5a（Vector/Rotator/Color）→ `0x08166255` 调 `Struct vtable+0x88 SerializeBin`；否则 `0x081662b7 call [eax+0x8c]` = `Struct::SerializeTaggedProperties(Ar, Value, 0)`（第 4 参 UClass*=0）。**无 CPF_Travel 检查**；对每个 struct 元素再次走 §3.3 的 tagged 保存循环，逐个成员写入 `FPropertyTag`。

**判定**：struct 成员 `CPF_Travel` 不参与保存条件；去掉后保存字节中的成员 `PropertyFlags`（仅当类描述对象本身被序列化时）只清 bit16，成员值序列化完全一致。

---

## 4. 加载路径：`LoadPackage → CreateExport/Preload → UObject::Serialize → 反序列化 struct 成员`

| 跳 | 地址 | 指令要点 | 等级 |
|---|---|---|---|
| `UObject::LoadPackage` | `0x0815b130` (`UnObj.cpp:2492`) | `GetPackageLinker @0x815b19e` → 新建 `ULinkerLoad`；`0x815b1d0 LoadAllObjects(linker)`；无 Travel 检查 | 反汇编推断 |
| `ULinkerLoad::ULinkerLoad` | `0x08179260` (`UnLinker.cpp:156`) | 次 FArchive vptr `0x84676c0`；`0x0817947e ArIsPersistent([+0xc0])=1`；**`0x08179495 ArIsLoading([+0xb4])=1`**；ArIsSaving=0、ArIsTrans=0；`0x81794e0 operator<<(FPackageFileSummary&)` 后按包 summary 设 ArVer=0x76 / ArLicenseeVer=2 | 反汇编推断 |
| `ULinkerLoad::LoadAllObjects` | `0x08178f20` (`UnLinker.cpp:563`) | 循环 Exports 调 `CreateExport(i)` @`0x8178f5f`；`ULinkerLoad::Create 0x8178f90` 经 `FindExportIndex→CreateExport` | 反汇编推断 |
| `ULinkerLoad::CreateExport` | `0x08178a60` (`UnLinker.cpp:686`) | `0x8178c8f call [eax+0x6c]`（**`ULinkerLoad::Preload`，vtable `0x8467628+0x6c=0x8175710`**，参数 `(this=linker, Class)`）；`0x8178cea StaticConstructObject`；`0x8178d01 SetLinker`；`0x8178d5f` 写 UStruct::SuperStruct；`0x8178dc7 mov eax,[ebx]` + `0x8178dcc call [eax+0x74]` = **`UClass::Bind`(`0x81283e0`)**；全函数无 CPF_Travel 检查 | 符号表实锤 + 反汇编推断 |
| `ULinkerLoad::Preload` | `0x08175710` (`UnLinker.cpp:636`) | `0x8175865..874` 清 object flag `0x200`/置 `0x8000`；**`0x8175880 call DWORD PTR [eax+0x34]`** = `obj->Serialize(&linker[+0xa4])`；后验 Tell/export size 并 Seek 回退 | 反汇编推断 |
| `UObject::Serialize (load)` | `0x08153531` | ArIsLoading=1、ArIsTrans=0 → 与保存同一 `Class::SerializeTaggedProperties(0x812ad40)` | 反汇编推断 |

### 4.1 加载侧 `SerializeTaggedProperties 0x0812ad40` 逐指令

`0x0812ad77` 查 `ArIsLoading [ebp+0x10]`（两者皆 0 断言 `0x812b7b8`）；`0x0812adaf test edx,edx` → 加载分支从 `0x0812adc8` 开始：

1. `0x0812add3 call 0x812cf80` 读 `FPropertyTag`：`0x0812cfce call [vptr+0x1c]` 读写 `tag.Name`；`Name.Index==0` 时 `0x0812cfd6` 直接返回并终止循环（`0x0812addc test eax,eax`）；否则 `0x0812d027 call [vptr+0x8]` 读 `Info`，`0x0812d02a movzx edx,[esi+1]; and eax,0xf` 得 `Type`；`Type==0xa` 时 `0x0812d13c` 读 `ItemName FName`。
2. `0x0812adeb mov ebx,[ecx+0x64]`：从 `this->PropertyLink` 沿 `UProperty::PropertyLinkNext(0x4c)` 查找；`0x0812ae03 cmp eax,[ebx+0x20]` 按 `tag.Name.Index` 匹配属性名。
3. 类型兼容：`0x0812ae08 cmp BYTE PTR [esp+0x3c],0x7`（StringProperty 兼容，`0x812af93 cmp al,0xd` StrProperty）；`0x0812ae23 cmp BYTE PTR [esp+0x3c],0x9`（ArrayProperty，`Cast<UArrayProperty> @0x812e7e0`，`0x812ae49` 比较 Inner GetID）；一般属性 `0x0812ae62 call [eax+0xb8]` `prop->GetID()` 与 `tag.Type` 比较；`0x0812b093 cmp BYTE PTR [esp+0x3c],0xa` → `0x0812b8e5 CastChecked<UStructProperty>` 并在 `0x0812b8f3 cmp [esp+0x44],eax` 检查 `prop->Struct->Name.Index == tag.ItemName`。
4. 边界与过滤：`0x0812b084 cmp edx,ecx`（`tag.ArrayIndex < prop.ArrayDim`）；`0x0812b0a1 mov eax,[ebx+0x3c]; test ah,0x10` 检查 `CPF_Native`；`0x0812b6c7 test ah,0x20` + `[ebp+0x1c]` 检查 `CPF_Transient & ArIsPersistent`；`0x0812b6d7 test eax,0x20000000` 检查 `CPF_Deprecated & ArIsSaving`。**无 `0x10000` 测试**。
5. `0x0812b71a call 0x812d2f0 FPropertyTag::SerializeTaggedProperty` 读回属性；`0x0812b71f..79b` 在 `ArVer<=0x75` 时校验 `Tell` 与 `tag.Size` 并 `Seek` 跳过。

**成员 flag 缺失是否影响读入**：不影响。`UArrayProperty::SerializeItem (load)`（`0x81664d0 FArray::Realloc` + `memset` → `0x081664b6 call ebp` 逐元素调 `Inner->SerializeItem`）和 `UStructProperty::SerializeItem (load)`（`0x081662b7 call [eax+0x8c]` 进入 struct tagged 加载循环）均不查成员 `CPF_Travel`；成员按 tag 名匹配 + 类型兼容即读回。

---

## 5. `Postal2Game.u` 属性 flag 实查与重建语义对照

按 `UObject::Serialize` / `UField::Serialize` / `UProperty::Serialize` 的包字节布局（`FCompactIndex` 对象引用、4B ArrayDim、4B PropertyFlags、FName Category、可选 RepOffset/CommentString、ArrayProperty 尾部 Inner 引用、BoolProperty 在 ArIsSaving=1 不写 mask）对目标导出逐字节解码：

| 导出 | 包偏移 / 大小 | PropertyFlags | 分解 |
|---|---:|---|---|
| `GameState.GameStateVariables`（外层 ArrayProperty） | 275635 / 98 | `0x02410000` | `CPF_Travel(0x10000) | CPF_NeedCtorLink(0x400000) | CPF_CommentString(0x2000000)` |
| `GameStateVariables.Inner`（StructProperty） | 798216 / 14 | `0x00400000` | 仅 `CPF_NeedCtorLink`（无 Travel/CommentString） |
| `DynamicGameStateVariable.VarName` | 352060 / 45 | `0x02010000` | `CPF_Travel | CPF_CommentString` |
| `DynamicGameStateVariable.Value` | 345437 / 54 | `0x02010000` | `CPF_Travel | CPF_CommentString` |
| `DynamicGameStateVariable.sValue` | 390469 / 53 | `0x02410000` | `CPF_Travel | CPF_NeedCtorLink | CPF_CommentString` |
| `DynamicGameStateVariable.bDayOnly` | 443772 / 61 | `0x02010000` | `CPF_Travel | CPF_CommentString`（无额外 bool mask 字节） |
| `DynamicGameStateVariable`（Struct） | 443886 / 22 | 原始字节已解码 | 上述四成员为独立 UProperty 导出对象，flags 在各自导出中 |

源码对照：

```uc
-- ref/v1407-kizoky/Postal2Game/Classes/GameState.uc:526-532
struct DynamicGameStateVariable
{
    var travel name VarName;
    var travel float Value;
    var travel string sValue;
    var travel bool bDayOnly;
};
-- 两树 555 行相同：
var travel array<DynamicGameStateVariable> GameStateVariables;

++ rebuild/Postal2Game/Classes/GameState.uc:526-532
struct DynamicGameStateVariable
{
    var name VarName;
    var float Value;
    var string sValue;
    var bool bDayOnly;
};
```

**语义等价结论**：rebuild 去掉的仅是 4 个 struct 成员的 `CPF_Travel`（及 usagi 解析兼容性），四成员的名字、类型、顺序、默认值和 `CommentString` 均不变；外层 array 的 `CPF_Travel` 保留。由于 §1.3 证明无成员级 `CPF_Travel` 消费者，§2–§4 证明旅行导出/保存/加载三条路径的条件均不读成员 bit16，**三项均语义等价**。包内 `UProperty::Serialize` 读取到的成员 `PropertyFlags` 只有 bit16 差异，不改变任何分支结果。

---

## 6. 全树 struct 成员 `travel` 普查（方法与结果）

- 方法：Python 遍历 `rebuild/`（2331 个 `.uc`）与 `ref/v1407-kizoky/`（2324 个 `.uc`）；先去 `//`、`/*...*/` 注释和字符串字面量，按 `struct NAME { ... }` 大括号配平确定块作用域，在块内逐条 `var ...;` 声明中查全词 `travel`。
- `rebuild/`：**0 命中**；`ref/v1407-kizoky/`：**4 命中**，全部在 `ref/v1407-kizoky/Postal2Game/Classes/GameState.uc:528-531`（输出行号为去注释后行号偏移 2，对应原文件 528–531 行）。
- `diff -u ref/v1407-kizoky/Postal2Game/Classes/GameState.uc rebuild/Postal2Game/Classes/GameState.uc` 仅这 4 行不同；外层 `555` 行 `var travel array<DynamicGameStateVariable> GameStateVariables;` 两树一致。
- `rebuild/ERROR_FIX_REPORT.md:189-232` 记录 usagi 0.7.0 `lint` 在 `GameState.uc:528:18` 报 `error[syntax]: expected var_size`（把 `travel` 当类型名），去 4 行 `travel` 后 error=0；rebuild 侧对应提交 `9c3c7223`。**本节脚本实锤确认 rebuild 全树 struct 成员改动仅此一处**。

---

## 7. 与既有 native 报告的关系

`native/NATIVE_SAVE_SERIALIZE_REPORT.md:178`、`native/NATIVE_ENGINE_SERIALIZE_REPORT.md:206`、`native/23_NATIVE_ENGINE_SERIALIZE_CALLSITES.csv:17` 曾把“struct 成员无 travel 是否随外层 array 序列化/保存”标为**未验证**（并提醒 `ExportProperties` 按每个 UProperty 自身 flag 判定）。本次逐指令追踪闭合该断链：

- `ExportProperties` 文本路径并非旅行导出路径；旅行文本由 `ExportTravel→UProperty::ExportText→UArrayProperty/UStructProperty::ExportTextItem` 完成，只对顶层属性测 `CPF_Travel`。
- 二进制保存/加载路径为 `UStruct::SerializeTaggedProperties` + `UArrayProperty/UStructProperty::SerializeItem`，仅测 Native/Transient/Deprecated 与默认值/类型兼容，不测 Travel。

本步**未修改**上述封存 native 文件；冲突处按本步新反汇编结论定死。

---

## 8. 仍断链与未验证项（实扫范围与方法）

| 项 | 状态 | 范围 / 方法 / 缺口说明 |
|---|---|---|
| UCC 编译与运行时读写档/旅行往返 | **未验证** | 本步只读静态分析；未运行 `ucc`/`make`、未启动游戏、未碰 `.usa`。去 4 行 `travel` 后 rebuild 包能否被 UCC 生成并在实际存档/旅行中往返一致，需运行时实测。 |
| `ExportTravel` 上层 Tick 触发条件 | 未在本步重扫 | 采用封存 `native/19_NATIVE_EXPORTTRAVEL_CALLSITES.csv`（Tick 4 处调用：Section 1/2 各 actor 与 Inventory 链）；本步仅展开 `ExportTravel` 内部与子调用。 |
| `FPropertyTag.Info` 高位编码完整枚举 | 部分实锤 | 已逐指令核对 `0x0812b4b0..51d`（Size 分桶 1/2/4/0xc/0x10/0xff/0x10000 → `0x10..0x70`）、`0x0812b539` bool/ArrayIndex bit7 及 `0x0812cf80..2c9`（读写与 1/2/4/8/0xc/0x10 bytes、bit7 变长 ArrayIndex）；未构造所有历史版本组合测试。 |
| `FName::StaticInit` 289 条硬编码名全表 | 已解出并交叉校验 | `objdump` + ELF PT_LOAD VA→file 映射 + UTF-16LE 解码；与 `CreateExport` 的 0xa2/0xa3 与 `SerializeTaggedProperties` 的 0x9/0xa/0xd 对比一致；其余名称未逐项跑到运行时。 |
| 其它代码是否读 `PropertyFlags` bit16 | 静态已穷尽 | 全 `.text` 扫 `test BYTE PTR [reg+0x3e],0x1`（18 处）与 `0x10000` 字面量（78 次 / 46 行）；`0x812b502` 已证为 `tag.Size` 分桶。若有间接计算 bit16 掩码的非立即数代码，静态扫描无法覆盖，标未验证。 |

---

## 9. CSV 自检结果（脚本实跑）

`code/gamestate_travel_serialization_callsites.csv` 表头 10 列：`path,stage,function,address,source_file,source_line,operand_or_flag,key_instruction,evidence_level,note`。

| 校验项 | 结果 |
|---|---|
| 含表头总行数 / 数据行数 | 110 / **109** |
| 分项对账（`path`） | `export_travel` **14** + `save` **31** + `load` **32** + `fname_types` **18** + `package_flags` **7** + `survey` **7** = **109** ✔ |
| `stage` 对账 | `travel_export` 14 + `save_package` 31 + `load_package` 32 + `fname_staticinit` 18 + `shipped_package` 7 + `full_tree_and_binary` 7 = 109 ✔ |
| 证据等级对账 | `反汇编推断` **76** + `符号表实锤` **29** + `脚本实锤（file:line）` **4** + `未验证` 0 = **109** ✔（均属允许四种） |
| 字段数 ≠ 表头行数 | **0**（109/109 均 10 列） |
| 引号 / 转义 | 含逗号字段均加双引号，无反斜杠转义（`\"` = 0），48 数据行含引号字段，0 处 `""` 内嵌引号；UTF-8 无 BOM、LF、无 CRLF |
| `address` 列约定 | 仅放主体指令地址；**91 有地址 / 91 唯一 / 0 重复 / 18 无地址**（7 包字节 + 7 全树/扫描 + 4 加载侧复用已列地址，均在 note 注明）；全部为 `0x` + 8 位小写 hex，全部落入全 `.text` 反汇编地址集，函数归属经 `c++filt` 校验通过 |

自检脚本：`python3 csv.reader` 逐行字段数/等级/地址格式/BOM/转义校验 + `/tmp/opencode/p2bin_full.asm` 地址集与函数起点归属校验（本步未修改任何封存 CSV）。
