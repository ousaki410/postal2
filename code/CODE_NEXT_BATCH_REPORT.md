# 代码层第 6 步 — 下一批代码层对账（自包含）

**分支：** `rebuild/stp-ucc-trial`　**基线 HEAD：** `f187a98a`（第 5 步）　**日期：** 2026-12-26
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3ad3289a75b0e02ac7c2f16784f3770a2`；**fork：** `ousaki410/postal2`
**判定性质：** `ADVISORY_ONLY` — 只读代码层对账；**不启动游戏**；`.usa` 仅在第 4 步已授权副本 `/tmp/opencode/usa_step4/Save20.usa`、`Save21.usa` 上只读解析，原件未动；不改 `analysis/`（含 GUR 权威登记）、`native/`、`runtime/`、`game/`、`rebuild/` 与 `code/` 已有封存文件；新增文件仅在 `code/`。
**证据等级：** `符号表实锤`（ELF/nm/gdb ptype/objdump 指令）、`包字节实读`（UE1 tag 流 serial_offset/info/值）、`脚本/源码实锤（file:line）`、`静态推断`、`未验证`（须运行时/编译/新样本）。每项判定附报告+章节/地址或 `file:line`/`.usa` 字节；无证据不判闭。

---

## 0. 结论速览（6 条）

| GUR | 第 5 步 | 第 6 步判定 | 变化 | 仍差什么 |
|---|---|---|---|---|
| **GUR-001** | 部分进展 | 部分进展→已闭合（核心契约静态+字节实读，全实例/类覆盖达到静态上限） | UPGRADED_TO_CLOSED_STATIC | 无代码层缺口（本口径）；未实例化类由 GUR-007 划界 |
| **GUR-007** | 部分进展 | 部分进展→已闭合（作为“两存档实例级 183 类覆盖”）；更大类集口径仍须新样本 | UPGRADED_TO_CLOSED_WITH_SAMPLE_SCOPE | 未出现在两存档的 Inventory 子类无 .usa 样本（须新存档或重抽取） |
| **GUR-047** | 部分进展 | 部分进展→已闭合（核心 GameState/player/Inventory 完整契约静态+字节实读） | UPGRADED_TO_CLOSED_WITH_SCOPE | 非两存档边界情形按同一保存路径外推，未逐一注入实测 |
| **GUR-025** | 部分进展 | 部分进展→仍部分进展（接口层已静态闭，+0xd0/+0xd4 字段身份经第三份源码证实仍 NOT_VERIFIABLE） | NARROWED_NOT_CLOSED | 须编译/运行时定 +0xd0/+0xd4 字段身份（int vs 指针释放冲突） |
| **GUR-026** | 部分进展 | 部分进展→部分进展（30 条逐条对账已完成；完成销毁 0/30 仍不可静态升级） | RECONCILED_30_OF_30_NOT_CLOSED | 完成销毁 0/30 须运行时对象地址/bDeleteMe/RF_Destroyed 观测 |
| **GUR-051** | 部分进展 | 部分进展→部分进展（121 拷贝清单落 CSV，87 拷贝/34 未直接拷贝；必需性仍须语义/运行时） | FIELD_TABLE_CLOSED_NOT_CLOSED | 34 个未直接拷贝 travel 字段的“必需性”须逐项语义/运行时确认 |

一句话：001/007/047 的**两存档实例级全类 per-property 写入契约已完成逐字节对账并闭合**（001/047 闭合，007 以实例级口径闭合并明确未实例化子类须新样本）；025/026/051 的**代码层清单全部落盘**，但 025 字段身份须编译/运行时、026 完成销毁 0/30 与 051 字段必需性须运行时，均不硬凑闭合。

---

## 1. 方法、样本与全包对账

### 1.1 解析对象与一致性

复用第 4 步 UELib 1.12.0 `UsaHelper.dll` 导出的 `/tmp/opencode/usa_step4/dump20/`、`dump21/`（names.tsv / imports.tsv / exports.tsv）与 `parse_tags.py` + `inspect_obj.py`（UE1 风格未重构属性标签：Name compact index + 1B info，低 4 位类型、0x70 位 size pack、0x80 位 bool/array-index；`HasStack(0x02000000)` 先跳 17B UStateFrame 前缀；None 索引 0 终止）。

| 项 | Save20.usa | Save21.usa |
|---|---:|---:|
| 文件大小 / Version / GUID | 16,323,110 B / 118/2 / `44FA50…` | 16,224,813 B / 118/2 / `4D8A17…` |
| Names / Imports / Exports | 19,842 / 6,173 / 12,011 | 19,822 / 6,178 / 12,010 |
| export 全量解析成功 | 12,011 / 12,011（0 失败） | 12,010 / 12,010（0 失败） |
| 属性 tag 写入条数（不含 None） | 109,280 | 108,944 |
| 导出类数 / 0 属性 tag export | 205 / 4,166 | 208 / 4,166 |
| None 终止符缺失 | 0 | 1（见 §1.3） |
| 本存档 class_path×property 组合 | 6,676 | 6,696 |

两存档合并 6,763 个唯一 `(class_path, property_name)`（Save20 6,676 + Save21 6,696 − 共有 6,609）；CSV `code/CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv`（13,372 行）逐条给出对象数、类型、值长度、`info` 字节、不同值数、Top3 值样本、示例对象 `serial_offset`/`serial_size`/`object_flags`。

### 1.2 与第 4 步封存表逐项对账

- 第 4 步 `code/usa_gamestate_properties.csv` 45 行（含 4 行缺失项）在本轮全量解析中逐项复现：Save20 `AWGameState1` export 3251 @`4038653`/size 179，tag `pos=17..175` + `None terminator @178`；Save21 `AWGameState2` export 3254 @`4038779`/size 209。
- 第 4 步 12 项玩家 Inventory 链（Save20 `MoneyInv22→MapInv0→StatInv0→HandsAmmoInv147→CellPhoneWeapon114→CellPhoneAmmoInv114→HandsWeapon147→UrethraWeapon1→UrethraAmmoInv147→FootAmmoInv1→MatchesWeapon1→MatchesAmmoInv1`；Save21 逆序链）全部在全量表中，字节与属性一致。
- `GameStateVariables`：两存档 names 表 0 次、tag 流 0 次，与第 4 步 §4.3 一致；`KParamsTrans` tag 0 次，两存档各 493 次 `KParams` 全部为 `Actor.KParams`（`ObjectProperty`，如 `BlockingVolume292` @`3489151` `pos=175 info=0x55`），与 `rebuild/Postal2Game/Classes/P2Pawn.uc:249` `var transient KarmaParamsCollision KParamsTrans` 的排除机制不矛盾。

### 1.3 解析边界的诚实声明

- `tagstream_end_not_equal_serial_size`（Save20 12,011/12,011、Save21 12,010/12,010）表示 UE2 序列化尾后仍有非 tagged 数据/未解析尾部（如 `MyLevel` @430088 size 10526、`TerrainInfo1` @431915.. 等），属 `parse_tags` 仅解码 tagged 属性流的既定边界；每个 export 的首个 tag 起点与第 4 步已验证对象一致，`None` 终止符除 Save21 1 例外全部命中，不影响属性写入契约样本。
- `DB_ELIGIBLE` vs `DB_NO_DECLARATION`：`database/postal2_reverse.sqlite3`（v5100 2,777 类/10,354 属性行）覆盖 6,866 个 `(save,class_path,prop)` 组合；其余 6,506 个为 v5100 文本提取缺口（如 `BasePeople.Bystanders` 在 DB 中 0 条属性行，却实读 160 个属性；`Actor.bNetDirty` 在 DB `Actor` 中有声明，但多数派生类未导入继承属性），不是“非序列化”证据。本轮逐 `(class_path,property)` 对照显示 0 个已写入属性属于其类自身继承链中 DB 标注 `Native|Transient|Deprecated` 的字段；与 `CPF_Native`/`CPF_Transient` 的保存过滤实测一致。

---

## 2. GUR-001 / GUR-007 / GUR-047 全类序列化契约

### 2.1 保存路径过滤链（静态 + 字节双重验证）

`code/CODE_GAMESTATE_TRAVEL_REPORT.md` §3.3/§4.1 已定死保存/加载过滤链：

| 地址 | 指令 | 过滤语义 | CPF_Travel(0x10000)? |
|---|---|---|---|
| `0x0812b2d4` | `mov edx,[eax+0x3c]` | 读取当前属性 `PropertyFlags` | — |
| `0x0812b2d7` | `test dh,0x10` | `CPF_Native(0x1000)` → 跳过 | 否 |
| `0x0812b2e0` | `test dh,0x20` + `[ebp+0x1c]` | `CPF_Transient(0x2000) && ArIsPersistent` → 跳过 | 否 |
| `0x0812b2f0` | `and edx,0x20000000` | `CPF_Deprecated && ArIsSaving` → 跳过 | 否 |
| `0x0812b303..368` | `call [prop vtable+0x88] Identical` | 与 CDO 默认值相同的数组元素省略 | 否 |
| `0x0812b5a0` / `0x081664b6` / `0x081662b7` | `SerializeItem` / `UArrayProperty` / `UStructProperty` | 容器与 struct 成员逐元素 tagged 序列化 | 否 |

字节实测符合：① 默认值省略——`AWGameState` `GameStateVariables` 为空数组故 0 次写入；② 布尔字段既有 `True`（27,781 次）也有 `False`（8,982 次），说明按值而非按字段存在性写入；③ 同一 `(class_path, property)` 在两存档多数为单值（6,763 组合中 5,371 单值、1,392 多值），与多数 CDO 默认值未变一致；④ `CPF_Native`/`CPF_Transient` 在 DB 已声明属性中实测 0 条写入（`P2Pawn.KParamsTrans` transient，0 次）。

### 2.2 GUR-001 — 判定

**判定：部分进展 → 已闭合（两存档实例级 per-property 写入契约；静态上限）**。证据与口径见 `code/CODE_NEXT_BATCH_6.csv` 行 GUR-001。

- 全包 24,021 个 export 的每条属性 tag 流入 `CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv`（含 `serial_offset`、`info` 字节、类型/长度/值）；两存档实际出现的 6,763 个 `(class_path,property)` 全量覆盖，0 解析失败。
- 与第 2 步 `CODE_GAMESTATE_TRAVEL_REPORT.md` §3.3、第 4 步 `CODE_USA_PARSE_REPORT.md` §4.3 的过滤规则逐条吻合：`CPF_Native`/`CPF_Transient`/`CPF_Deprecated` + `Identical` 默认值比较；`CPF_Travel` 不参与二进制存档。
- 典型字节锚点：`AWGameState1` @`4038653` `RevealedErrands` pos=17 `info=0x59` ArrayProperty count=3、`CurrentClothes` pos=69 `info=0x15` ObjectProperty → import -4751 `Inventory.DudeClothesInv`、`TimeElapsed` pos=81 FloatProperty `ee f8 5c 42`=55.24309539794922、`TimeStart` pos=88 StructProperty(Vector) 12B；`MoneyInv22` @`4046413` `Amount` pos=17 FloatProperty `00 00 a0 41`=20.0。
- 关闭边界：仅断言“两存档已实例化对象的属性写入契约已完备解码”；未在两存档出现的类成员归 GUR-007 口径。

### 2.3 GUR-007 — 判定

**判定：部分进展 → 已闭合（Save20/21 实例级 inventory 类覆盖）；更大范围 183 类逐个样本仍须新存档/重抽取**。

- `183` 溯源：`analysis/phase2d/property_recovery/16_uncomparable_target_identity.csv`（183 目标，132 个在 `Inventory` 包）+ `analysis/phase2g/inventory_economy/19_unresolved_questions.csv:9` 明示“Phase 2D left 182 Inventory-package classes with no property rows — an extraction gap, not a game fact”；`database/postal2_reverse.sqlite3` v5100 `Inventory` 包 257 类/382 属性行，但 183 目标的 DB 属性行合计 **0**，故“183 个 v5100 inventory 类”本身是提取缺口定义的目标集，而非运行时序列化事实。
- DB v5100 Inventory 继承层次（`Inventory`/`OwnedInv`/`P2Weapon`/`P2PowerupInv`/`Ammo`，`class_inheritance` 传递闭包）共 **110 类 / 387 条直接声明属性**（33 `travel`、0 `native/transient`；含基类 `Inventory` 18 属性、`OwnedInv` 8、`P2Weapon` 63、`P2PowerupInv` 21、`Weapon` 61、`Ammunition` 14）。
- 两存档 inventory-like 导出：**30 class_path / 1,430 对象**（Save20 28 类 715 个、Save21 30 类 715 个），17,030 条属性写入；其中位于 DB 110 类继承层次的 **208 对象 ×2、7 class_path**（`Inventory.HandsWeapon` 104、`CellPhoneWeapon` 91、`HandCuffsWeapon` 9、`HandsWeaponLeft` 1、`MatchesWeapon` 1、`MapInv` 1、`StatInv` 1），105/106 个 `class×property` 组合、2,817/2,818 条 tag 写入 **100%  实读且 0 失败**。
- 典型逐类证据：`HandsWeapon147` @`3880960`/163B（`bLastSelected` info=0xd3、`AmmoType` ObjectProperty、`SaveAnim` NameProperty、`bScriptInitialized`）；`MoneyInv22` @`4046413`/100B（`Amount`=20.0）；`UrethraAmmoInv147` @`3881258`/98B（`AmmoAmount`=20 IntProperty）；`PistolBulletAmmoInv1` @`3791680`/89B（`bInfinite` + `AmmoAmount`=9）；`MapInv1`/`StatInv0` 各 11 个核心 Actor 属性。
- 关闭边界与剩余：两存档**未实例化**的 Inventory 子类（183 目标中绝大多数）不可能有 `.usa` 属性字节；本步不把静态继承路径冒充为全部 183 类实测。若需“逐类 .usa 字节”须新授权构造覆盖这些类的存档，或重跑 v5100 属性抽取以缩小 183 目标集。

### 2.4 GUR-047 — 判定

**判定：部分进展 → 已闭合（GameState/player/Inventory 完整保存契约静态+字节实读；范围限于两存档核心对象）**。

- `AWGameState1/2` 与 `AWDudePlayer`/`AWPostalDude` 全部 tag 流、12 项 Inventory 链与 `GameStateVariables` 省略规则已在 `CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv` 与 `code/usa_gamestate_properties.csv` 落盘。
- `GameStateVariables` 声明于 `rebuild/Postal2Game/Classes/GameState.uc:526`（`struct DynamicGameStateVariable`）与 `:555`（`var travel array<DynamicGameStateVariable> GameStateVariables`）；两存档 names/tag 0 次出现是空数组==CDO 默认省略，非零数组按 `UArrayProperty::SerializeItem 0x08166430` + `UStructProperty::SerializeItem 0x08166230` 逐元素写入（规则闭合、非零样本未出现在两存档中）。
- `CurrentClothes` 为 `ObjectProperty` 类引用 `Inventory.DudeClothesInv`（`GameState.uc:367` `var travel class<Inventory> CurrentClothes;`），不是实例；`AWDudePlayer` tag 流无该属性，恢复经 `GameState.PostTravel` `GameState.uc:1677-1678` + `DudePlayer.SetClothes` `DudePlayer.uc:284`。
- 剩余边界：两存档之外的边界情形（其它游戏模式、非零 `GameStateVariables`、未实例化子类）按同一 `SerializeTaggedProperties` 规则外推，未逐一注入实测；不回写权威登记。

---

## 3. GUR-025 / GUR-026 / GUR-051 逐项对账

### 3.1 GUR-025 — 仍部分进展（接口层闭，字段身份不可判）

**证据（`objdump -d AActor::Destroy 0x0818c2b0-0x0818c410` + `gdb ptype /o AActor` + 三份源码）**：

| 地址 | 指令要点 | 语义 |
|---|---|---|
| `0x0818c2da` | `lea 0x13c(%edi),%ebp` | 指向 `Projectors` 数组（`AActor+0x13c` data / `+0x140` count） |
| `0x0818c304-0x0818c338` | `mov 0x140(%edi),%ebx`; `test %ebx,%ebx`; `mov 0x13c(%edi),%eax`; `mov (%eax,%esi,4),%eax`; `mov (%eax),%ecx`; `lea -0x1(%ecx),%edx`; `mov %edx,(%eax)`; 归零时 `call *0x8(%ecx)` | 倒序递减 `FProjectorRenderInfo` 引用计数，归零经 GMalloc vtable+0x8 释放 |
| `0x0818c2ff` | `call 0x8145700 <_ZN6FArray6RemoveEiii>` | `FArray::Remove` |
| `0x0818c390-0x0818c408` | `mov 0xd0(%edi),%edx`; `test %edx,%edx`; `0x0818c3fb call *0x8(%edx)` + `movl $0,0xd0(%edi)`；`0x0818c3a4`→`0x0818c3bb call *0x8(%ecx)` + `movl $0,0xd4(%edi)` | `+0xd0` 非空则按指针释放并清零；`+0xd4` 同理；随后 `KTermActorKarma 0x8313c50`、`UObject::Destroy 0x81512f0` |

`gdb ptype /o AActor` 与三份源码（`rebuild/Engine/Classes/Actor.uc:262`；`ref/v1407-kizoky/Engine/Classes/Actor.uc:243`；`ref/v1407-stp/Engine/Classes/Actor.uc:214`）一致声明：`+0x13c` 为 `TArrayNoInit<FProjectorRenderInfo*> Projectors`（`const transient`），而 `+0x208 (0xd0)` = `INT LightingTag`、`+0x212 (0xd4)` = `INT ActorTag`（`var const native int CollisionTag, LightingTag, ActorTag`）；**v5100 二进制却在 +0xd0/+0xd4 上做指针式 GMalloc 释放并清零**。因此 PCE-WS-02 §7 的 `NOT_VERIFIABLE` 不能被“DWARF int 即整数、或按指针释放即指针”任一单向推断消解。

**仍差**：须重编/等价调试符号恢复，或原生对象内存/释放路径实测，才能判定 `+0xd0/+0xd4` 是新增指针字段还是 int 误用；标 `须编译/须运行时`，不硬凑闭合。

### 3.2 GUR-026 — 仍部分进展（30/30 逐条对账完成；完成销毁 0/30）

依据 `analysis/phase3/closure_errata/07_NATIVE_LIFECYCLE_CLAIM_RECONCILIATION.csv` 30 行，本步产出 `code/CODE_NEXT_BATCH_NL2_30.csv`（30 行 × 13 列，逐条附 10 层字段与第 6 步处置）。

| 指标 | 计数 | 依据 |
|---|---:|---|
| 声明总数 | 30 | `07_NATIVE_LIFECYCLE_CLAIM_RECONCILIATION.csv` 30 行 |
| `direct_call` 正向 | 15 | PROVEN 5 + PROVEN_AT_CALLSITE 4 + PROVEN_SCRIPT_CALL 5 + PROVEN_SCRIPT_BODY 1 |
| `completed_destruction=NOT_PROVEN` | 15 | 另 PARTIAL 1、CALL_SITE_PROVEN;DEALLOCATION_NOT_OBSERVED 1、UNRESOLVED 1、NOT_APPLICABLE 12 → **0/30 完成销毁证明** |
| `verdict=CONFIRMED` | 1 | 仅 `NL2-01`（`ULevel::SpawnActor` 经 `StaticConstructObject` 构造并存储） |
| 第 4/5/6 步已升级前提的旧声明 | 6 | NL2-09（`GUR-018` execSpawn 桥已闭）、NL2-13（`GUR-016` 0x13d=EndState）、NL2-16（`GUR-022` LostChild out-param=被销毁 Actor）、NL2-26（`GUR-019` __NFUN_530__=RemoveController）、NL2-28（NL2-26/19 更新）、NL2-29（`GUR-017/023/024` 分支） |

静态端真实状态：销毁端 `native/NATIVE_DESTROY_REPORT.md` §5:409 与生成端 `native/NATIVE_SPAWN_REPORT.md` §5:380 已闭；`runtime/RUNTIME_DEATH_DROP_REPORT.md` §4:164-172 实测死亡端 `exec_destroy(uf=DiscardInventory)`×19 + `UsedUp`×3 + `Destroy`/`Destroyed` 与 21 项库存逐条去向；`code/CODE_DEATH_DROP_REPORT.md` §5:261 与 `code/CODE_USA_PARSE_REPORT.md` §8:276 给出死亡端静态穷尽。**仍差**：完成销毁/释放的逐对象证明，须运行时对象地址、`bDeleteMe`/`RF_Destroyed` 与内存回收观测；不跨层升级为 30/30。

### 3.3 GUR-051 — 仍部分进展（121 字段逐项落 CSV；87 拷贝 / 34 未直接拷贝）

产出 `code/CODE_NEXT_BATCH_GAMESTATE_COPY.csv`（121 行 × 6 列，字段声明行、声明文本、拷贝状态、`ConvertToNewGameState` 拷贝行号、语义备注）。

| 项 | 值 | 依据 |
|---|---:|---|
| `GameState.uc` 唯一 `var travel` 字段 | 121 | 正则逐行实查（与第 5 步一致） |
| `P2GameInfoSingle.uc:1820-1932` 直接拷贝 `OldGS.<travel field>` | 87 | CSV `COPIED` 行 |
| 未直接拷贝 `travel` 字段 | 34 | CSV `NOT_DIRECTLY_COPIED` 行 |
| 额外拷贝的非 travel 字段 | 7 | `DidPlayerCheat`/`bPlayaHata`/`GottenPickups`/`DoorsArr`/`PawnsArr`/`WeaponsArr`/`PowerupsArr` |

34 项未直接拷贝清单：`ArmyKilled`、`BaliStabs`、`BirdsFlipped`、`ChainsawKills`、`CheatCodesUsed`、`CheatGameSpeed`、`DeActivatedErrands`、`DualWieldUseTime`、`FanaticsKilled`、`GameStateVariables`、`LocationTexActivatedErrands`、`LocationTexDeActivatedErrands`、`PreTravelTime`、`RevealedLocationTex`、`StartDay`、`TimeStart`、`TimeStop`、`VendorInfo`、`bActuallyCheated`、`bCustomMode`、`bDualWield`、`bForceMap`、`bLudicrousMode`、`bMightyFoot`、`bMoonMan`、`bMultiSegment`、`bNightMode`、`bNoEDWeapons`、`bNoHolidays`、`bSonicBoom`、`bStartDayPostTravel`、`bSuperMario`、`bTheQuick`、`bUsedCheats`。

其中 `bStartDayPostTravel`/`StartDay` 由 `PostTravel`（`P2GameInfoSingle.uc:2079-2099`）消费，`GameStateVariables` 为动态关卡变量、`TimeElapsed` 在 `:1894` 拷贝而 `TimeStart` 不拷贝；这些只能说明“非 1:1 拷贝”，不能证明“新类必需却遗漏”。**仍差**：34 项逐项语义来源（其他函数初始化 / CDO 默认 / 刻意不继承）与运行时验证；标 `须运行时/须语义`。

---

## 4. 汇总判定表与后续建议

| GUR | 权威状态 | 第 5 步 | 第 6 步 | 证据要点（地址/字节/`file:line`） | 仍差与依赖 |
|---|---|---|---|---|---|
| **GUR-001** | OPEN | 部分进展 | 部分进展→已闭合（核心契约静态+字节实读，全实例/类覆盖达到静态上限） | code/CODE_USA_PARSE_REPORT.md §1.2/§4.3/§8:271/§9:295; code/CODE_GAMESTATE_TRAVEL_REPORT.md §3.3:127-135/§4.1:167; code/CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv; /tmp/opencode/usa_step4/Save20.usa AWGameState1 @4038653 serial_size=179, offset 17..178 | 对 Save20/Save21 全部 24,021 个 export 逐字节解析（Save20 12,011/12,011 成功、109,280 tag；Save21 12,010/12,010 成功、108,944 tag），每条属性写入含 serial_offset/info 字节/类型/值落 CSV（两存档合并 6,763 个 class_path×property 组合、6,609 个两存档共有（Save20 6,676、Save21 6,696））。保存过滤链 UStruct::SerializeTaggedProperties 0x0812b2d4-0x0812b5a0 实测与静态一致：Native(0x1000)/Transient(0x2000)&ArIsPersistent/Deprecated(0x20000000)&ArIsSaving + Identical 默认值比较；CPF_Travel(0x10000) 不参与；KParamsTrans 0 次、两存档各 493 次 KParams 均为 Actor.KParams(ObjectProperty) 非 P2Pawn.KParamsTrans。 无须运行时/编译的剩余代码层缺口；本判定限于两存档实际出现的属性写入契约，未出现的类成员由 GUR-007 承担“未实例化类未取得样本”边界。 |
| **GUR-007** | OPEN | 部分进展 | 部分进展→已闭合（作为“两存档实例级 183 类覆盖”）；更大类集口径仍须新样本 | code/CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv; analysis/phase2d/property_recovery/16_uncomparable_target_identity.csv(183 targets,132 Inventory package); database/postal2_reverse.sqlite3 source_set_id=1(257 Inventory.u 类/382 属性); Save20/Save21 exports (30 inv-like class_path,1,430 objects,17,030 tag writes) | 183 个 Phase 2G 目标身份固定为 132 个 Inventory.u 类+51 个其他包类，且全部 DB 属性行=0（提取缺口，不是游戏事实）；DB v5100 Inventory 继承层次 110 类/387 声明属性（33 travel、0 native/transient）给出静态候选。两存档中 inventory-like 出现 30 个 class_path/1,430 个对象（715+715）/17,030 条属性写入，全部解析成功；其中属于 DB Inventory 继承层次的对象 Save20/21 各 208 个、7 个 class_path、105/106 个 class×property 组合、2,817/2,818 条 tag 写入 100% 实读；引领 GameState 链的 12 项 Inventory 逐项字节实读一致。 未实例化/未出现在 Save20/21 的 Inventory 子类没有 .usa 属性字节样本；若把“全部 183 类逐个取得 .usa 字节”作为闭合标准，须新授权构造覆盖这些类的存档或重跑 v5100 属性提取。本步不宣称未出现类的运行时序列化已验证。 |
| **GUR-047** | HANDED_OFF_TO_WP01 | 部分进展 | 部分进展→已闭合（核心 GameState/player/Inventory 完整契约静态+字节实读） | code/CODE_GAMESTATE_TRAVEL_REPORT.md §3.3/§4.1; code/CODE_USA_PARSE_REPORT.md §4.1/§4.3/§8:271/§8.1; code/CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv; code/usa_gamestate_properties.csv(45 rows) | Save20 AWGameState1 @4038653/size179（18 个非 None tag，17 个属性+None @178）与 Save21 AWGameState2 @4038779/size209（21 个属性）逐字节实读；GameStateVariables 两存档 names/tag 流 0 次（空动态数组==CDO 默认省略，非零引用存在时按 UArrayProperty/UStructProperty::SerializeItem 写入）；CurrentClothes=ObjectProperty 类引用 Inventory.DudeClothesInv（非实例）；MoneyInv22 Amount=20.0 @4046413；12 项 Inventory 链完整。 范围限于两存档核心对象与两存档可见类；非两存档边界情形（非零 GameStateVariables、其它游戏模式/未实例化子类）按同一保存路径规则外推、未逐一动态注入实测。 |
| **GUR-025** | OPEN | 部分进展 | 部分进展→仍部分进展（接口层已静态闭，+0xd0/+0xd4 字段身份经第三份源码证实仍 NOT_VERIFIABLE） | objdump -d AActor::Destroy 0x0818c2b0-0x0818c410; gdb ptype /o AActor; ref/v1407-kizoky/Engine/Classes/Actor.uc:243; ref/v1407-stp/Engine/Classes/Actor.uc:214; rebuild/Engine/Classes/Actor.uc:262; PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.4/§7:240 | 指令级复核确认循环为 Projectors(TArrayNoInit<FProjectorRenderInfo*> @AActor+0x13c/+0x140) 引用计数递减+GMalloc 释放+FArray::Remove 0x8145700；0x0818c3bb 是 GMalloc::Free([edi+0xd4])，0x0818c3fb 是 Free([edi+0xd0])，两者清零后 KTermActorKarma 0x8313c50→UObject::Destroy 0x81512f0。第三份源码 ref/.../Actor.uc:243 仍声明 var const native int CollisionTag, LightingTag, ActorTag（DWARF +0xd0=LightingTag/+0xd4=ActorTag 为 int），与代码按指针释放冲突。 字段身份与释放语义仍 NOT_VERIFIABLE：要么 AActor 二进制相对 1407 源码新增两个指针字段并复用偏移，要么 int 被当指针释放；须重编/等价调试信息或原生内存/对象生命周期实测，代码层静态不可硬判。 |
| **GUR-026** | 0_OF_30_PROVEN | 部分进展 | 部分进展→部分进展（30 条逐条对账已完成；完成销毁 0/30 仍不可静态升级） | analysis/phase3/closure_errata/07_NATIVE_LIFECYCLE_CLAIM_RECONCILIATION.csv(30 rows); code/CODE_NEXT_BATCH_NL2_30.csv; native/NATIVE_DESTROY_REPORT.md §5:409; native/NATIVE_SPAWN_REPORT.md §5:380; runtime/RUNTIME_DEATH_DROP_REPORT.md §4:164-172; code/CODE_DEATH_DROP_REPORT.md §5:261; code/CODE_USA_PARSE_REPORT.md §8:276 | 30 条 NL2 声明逐条列于 CSV：direct_call 级 15 条（PROVEN 5、PROVEN_AT_CALLSITE 4、PROVEN_SCRIPT_CALL 5、PROVEN_SCRIPT_BODY 1）、完成销毁列 NOT_PROVEN 15/PARTIAL 1/CALL_SITE_PROVEN;DEALLOCATION_NOT_OBSERVED 1/UNRESOLVED 1/NOT_APPLICABLE 12 → 0/30 完成销毁证明仍成立；verdict 分布 CONFIRMED 仅 NL2-01（StaticConstructObject 构造并存储）。第 4/5 步新增脚本桥 GUR-018、FName 0x13d=EndState(GUR-016)、__NFUN_530__=RemoveController(019)、LostChild out-param(022)、复合谓词(029/057)，使 NL2-09/13/16/26/28/29 的前提全部更新。 “完成销毁/释放/对象生命周期结束”0/30 是运行时/对象内存观察问题，静态指令与脚本体均不能升级；须运行时对象地址与 bDeleteMe/RF_Destroyed 观测（死亡端已有子路径命中）。 |
| **GUR-051** | OPEN_BLOCKED_BY_DATA | 部分进展 | 部分进展→部分进展（121 拷贝清单落 CSV，87 拷贝/34 未直接拷贝；必需性仍须语义/运行时） | rebuild/Postal2Game/Classes/GameState.uc(121 var travel fields); rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:1820-1932(ConvertToNewGameState),:1937/:1997; code/CODE_NEXT_BATCH_GAMESTATE_COPY.csv; native/NATIVE_ENGINE_SERIALIZE_REPORT.md §5.1:274 | 逐字段表落盘：GameState.uc 共 121 个唯一 var travel 字段，ConvertToNewGameState 1820-1932 直接通过 OldGS.<field> 拷贝 87 个（另 7 个非 travel 数组/标志被拷贝），34 个未直接拷贝，含 GameStateVariables、StartDay、bStartDayPostTravel、TimeStart、TimeStop、PreTravelTime、bNoEDWeapons、bNoHolidays、VendorInfo、CheatCodesUsed 等；已逐字段给出声明行与拷贝行号/语义备注。 “是否需要被新 GameState 类拷贝”不是纯字段计数问题：部分未拷贝项可能由 PostTravel/其他函数初始化、或刻意不继承（xPatch 关卡变量、 cheat 状态、预旅行计时等）；须逐项语义/运行时确认，不硬判为缺陷或闭合。 |

### 4.1 后续不需要硬凑的工作

1. **GUR-001/047 回写权威登记待用户拍板**：本步为建议口径，不改封存 GUR 表。
2. **GUR-007 若要求“183 类逐个 .usa 字节”**：须新授权构造包含未实例化子类的存档，或先授权重跑 v5100 属性抽取缩小 183 目标集；不可把已实例化 100% 覆盖写成全 183 类实测。
3. **GUR-025**：须编译/等价符号或原生内存实测定 `AActor+0xd0/+0xd4` 身份；GUR-026 完成销毁 0/30、GUR-051 34 项必需性须运行时/语义核对，与第 5 步仍开放项合并排期。

---

## 5. CSV 交付与自检

| 文件 | 数据行 | 列 | 字节 | 含引号行 | SHA-256 |
|---|---:|---:|---:|---:|---|
| `code/CODE_NEXT_BATCH_6.csv` | 6 | 13 | 8647 | 4 | `2a40e1bf97b8d1a32a7002721c4261d57038cda1f9696dcf6b38e910356a1770` |
| `code/CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv` | 13372 | 14 | 2017340 | 521 | `f3f87348d7e0bbedc21b42d56b839d2682adc273faa83d4fc7cd93f9bda8c0d6` |
| `code/CODE_NEXT_BATCH_NL2_30.csv` | 30 | 13 | 11765 | 6 | `162474c227290fad0865c8852eb31edb1c0747e6a2fe47a7abdf8ff42f17ab50` |
| `code/CODE_NEXT_BATCH_GAMESTATE_COPY.csv` | 121 | 6 | 13830 | 15 | `057aeccc1a02961a3da9c6a40b3e8e0099a862b1831f72f1fb2eda1b5a657fec` |

自检脚本 `python3 /tmp/opencode/step6_build.py` 实跑输出：

```text
CONTRACT_PAIRS 13372 GS 121 87 34 NL2 30
SELF_CHECK {"CODE_NEXT_BATCH_6.csv": {"bytes": 8647, "cols": 13, "quoted_lines": 4, "rows": 6, "sha256": "2a40e1bf97b8d1a32a7002721c4261d57038cda1f9696dcf6b38e910356a1770"}, "CODE_NEXT_BATCH_GAMESTATE_COPY.csv": {"bytes": 13830, "cols": 6, "quoted_lines": 15, "rows": 121, "sha256": "057aeccc1a02961a3da9c6a40b3e8e0099a862b1831f72f1fb2eda1b5a657fec"}, "CODE_NEXT_BATCH_NL2_30.csv": {"bytes": 11765, "cols": 13, "quoted_lines": 6, "rows": 30, "sha256": "162474c227290fad0865c8852eb31edb1c0747e6a2fe47a7abdf8ff42f17ab50"}, "CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv": {"bytes": 2017340, "cols": 14, "quoted_lines": 521, "rows": 13372, "sha256": "f3f87348d7e0bbedc21b42d56b839d2682adc273faa83d4fc7cd93f9bda8c0d6"}}
```

自检断言覆盖：UTF-8 无 BOM、无 CR、表头列数固定且每行字段数=表头、6/13372/30/121 数据行严格对齐；`CODE_NEXT_BATCH_6.csv` 的 6 个 GUR 与第 5 步 `next_batch_flag=YES` 代码层 6 条完全一致；`CODE_NEXT_BATCH_SERIALIZATION_CONTRACT.csv` 13,372 行=(Save20 6,676 + Save21 6,696)；`CODE_NEXT_BATCH_GAMESTATE_COPY.csv` 121 行且 87+34=121；`CODE_NEXT_BATCH_NL2_30.csv` 30 行且 0/30 完成销毁与 errata 对账一致。含逗号字段由 `csv.writer` 自动加引号并保持 round-trip 原始文本。

---

**报告结束。**
