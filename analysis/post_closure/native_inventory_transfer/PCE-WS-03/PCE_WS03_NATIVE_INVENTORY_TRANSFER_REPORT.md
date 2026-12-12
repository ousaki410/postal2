# PCE-WS-03 — Native Inventory Transfer Mechanism Reconstruction

**Project:** POSTAL 2 v5100 Reverse Engineering  
**Program:** Post-Closure Research  
**Task ID:** PCE-WS-03  
**Authorization:** APPROVED — EXECUTION AUTHORIZED  
**Research mode:** Bounded Read-Only Static Analysis  
**Target GUR:** GUR-061  
**Output root:** `analysis/post_closure/native_inventory_transfer/PCE-WS-03/` (exactly 9 files)  
**Completion status:** `MECHANISM_PARTIAL`

---

## 基线预校验（pre-flight，所有匹配，未修改任何原件）

| 基线 | 期望哈希 | 观测哈希 | 结果 |
|------|----------|----------|------|
| 数据库 `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | MATCH |
| ELF `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | MATCH |
| Parser V2.1 `.../parser_v2/12_pilot_var_parser_v2_1.py` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | MATCH |
| WP03 disassembly `/tmp/opencode/postal2_disasm.txt` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | MATCH |

阶段结束后重新核对：全部基线保持匹配，未修改任何受保护资源。

---

## 1. GUR-061 的准确原始问题

取自权威 `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` 第 62 行，原样保存，未改写：

> **GUR-061** | F2 / DECOMPILER_HELPER_AMBIGUITY | WP04 / UR-WP04-06 | **"Where is UPendingLevel constructed/populated, and how is inventory transferred natively?"** | current_status: OPEN_BLOCKED_BY_NATIVE | blocking_scope: DECOMPILER | runtime_required: NO | related_global_ids: GUR-062 | evidence_needed: PendingLevel construction trace | disposition: PRESERVED | notes: Not reconstructed.

**本次研究的问题边界：** 聚焦“inventory transferred natively”（库存如何以原生方式转移），即 Pawn 与 Inventory 之间的所有权指针、链表成员关系、转移调用点、生命周期、travel 前后的库存处理。UPendingLevel 构造/填充部分已在 PCE-WS-02 有界地界定（见 PCE-WS-02 `04_NATIVE_CALLSITE_WINDOWS.csv` CW-07..CW-09），本次不重复，重点放在库存转移机制。

---

## 2. 研究状态

`MECHANISM_PARTIAL`。

静态研究已完成，可直接证明的结论：
- Inventory 所有权指针（`Owner`、`SetOwner`）与链表成员（`Inventory` 字段、链表头 `Pawn.Inventory`）在 `AddInventory`/`DeleteInventory` 中得到直接证实。
- 14 个与库存转移相关的调用点已定位（`AddInventory`、`DeleteInventory`、`GiveTo`、`TravelPreAccept`、`TravelPostAccept`、`CheckToTransferPlayerInventory`、`SendPlayerTo`、`PostTravel`、`TakeInventoryFromPlayer`、`AddInStartingInventory`、`CreateInventory`/`CreateInventoryByClass`、`P2Weapon.GiveTo`、`P2PowerupInv.PickupFunction`、`OwnedInv.ConsolidateItems`）。
- `bTakePlayerInventory` 标志控制 travel 时“取走玩家大部分库存”vs“保留 bForTransferOnly 拾取作为持久化载体”的分支。
- `TheGameState` 自身作为一个 Inventory 项通过 `Player.Pawn.AddInventory(TheGameState)` 随玩家 pawn 旅行，到达后用 `FindInventoryType(GameStateClass)` 从 pawn inventory 中取回（carrier）。
- 重复插入有防护（`AddInventory` 中 `if(Inv==NewItem) return false`）；`OwnedInv.ConsolidateItems` 做去重合并；`TakeInventoryFromPlayer` 是永久销毁而非转移。

**不可消除的边界（保持 NOT_VERIFIABLE / UNRESOLVED）：**
- 跨层级的指针身份（pointer identity）：没有任何 Inventory 项实例被证明在层级旅行中保持相同指针；实例被销毁/重生或按类重查。
- 库存守恒（money/ammo、成员集合前后相同）：无全局守恒不变式证据；单个成功调用点不等于全局守恒。
- 端到端跨层级转移作为单一原子操作：未被描帧为一个可追踪的完整流程。
- `bTakePlayerInventory` 被设为 true 的具体层级/运行时触发点未追踪（仅知在 `P2GameInfoSingle.uc:2613` 设为 true、使用后置 false）。
- `UPendingLevel` 构造/填充的完整调用方/工厂路径未追踪（已在 PCE-WS-02 界定为边界）。

**不得将任何 NOT_VERIFIABLE 自动升级为 CONFIRMED。** 即使单个调用点被确认，也不代表整个 Inventory transfer mechanism 已解决。

---

## 3. Inventory ownership model（`01_INVENTORY_OWNERSHIP_MODEL.csv`）

严格区分五种关系，不把它们统称为“Inventory ownership”：

| 关系 | 字段/机制 | 证据状态 | 来源 |
|------|-----------|----------|------|
| 实际 owner 指针 | `Actor.Owner`，由 `SetOwner(pawn)`（加入）/`SetOwner(None)`（移除）设置 | CONFIRMED | `P2Pawn/AddInventory.uc:45`；`P2Pawn/DeleteInventory.uc:64` |
| 链表成员（Inventory 字段） | `Inventory` 为 next 指针；`Pawn.Inventory` 为链表头；`AddInventory` 追加至尾、`DeleteInventory` 解链 | CONFIRMED | `P2Pawn/AddInventory.uc`；`P2Pawn/DeleteInventory.uc`；`ref/.../Pawn.uc` |
| Instigator | `GiveTo` 中 `Instigator = Other`；`DetachFromPawn(Instigator)` 用于解绑 | CONFIRMED | `ref/.../Inventory.uc:181-186`；`P2Pawn/AddInventory.uc` |
| LegalOwner（OwnedInv） | `TravelPostAccept` 通过 `UseTagToNearestActor(LegalOwnerTag,...)` 重绑 | CONFIRMED | `OwnedInv/TravelPostAccept.uc:15-19` |
| GameState 载体 | `TheGameState` 作为 Inventory 项存入 `Player.Pawn.Inventory` 链，到达后 `FindInventoryType(GameStateClass)` 取回；`bTakePlayerInventory` 为 travel 字段 | CONFIRMED（载体机制）/ NOT_VERIFIABLE（跨层级指针身份） | `SendPlayerTo.uc:113`；`PostTravel.uc:21`；`ref/.../GameState.uc:308` |

**关键区分：** 实际 owner 指针（OWN-001）≠ 链表成员（OWN-002）≠ 临时载体放置（OWN-005/OWN-007）≠ 引用传递（OWN-005）。`GameState` 载体机制被证实，但跨层级指针身份未验证。

---

## 4. 已确认的 transfer callsites（`02_INVENTORY_TRANSFER_CALLSITES.csv`）

共 14 个调用点（CS-001..CS-014），全部为 UnrealScript VM 函数，**无原生 ELF 符号/地址**（`instruction_address` 均标记为 script-only）。`native_index` 仅对 PCE-WS-02 已验证的记录，其余标记 NOT_VERIFIED，不新增任何原生索引映射。

| 调用点 | 函数 | 转移阶段 | 证据状态 |
|--------|------|----------|----------|
| CS-001 | P2Pawn.AddInventory | 所有权重分配 + 目标方链表插入 | CONFIRMED（含重复插入防护） |
| CS-002 | P2Pawn.DeleteInventory | 源方解链 + 所有权清除 | CONFIRMED |
| CS-003 | Inventory.GiveTo | 转移发起（请求）→ 通过 AddInventory 插入 | CONFIRMED |
| CS-004 | Inventory.TravelPreAccept | 验收（post-travel give 给 owner pawn） | CONFIRMED（ref 来源） |
| CS-005 | Inventory.TravelPostAccept | 验收（PickupFunction + OwnedInv LegalOwner 重绑） | CONFIRMED |
| CS-006 | P2GameInfoSingle.CheckToTransferPlayerInventory | 源方解链 + 持久化拾取载体创建（预转移） | CONFIRMED |
| CS-007 | P2GameInfoSingle.SendPlayerTo | 目标方验收（SpawnCopy+PickupFunction）+ 载体插入（AddInventory TheGameState） | CONFIRMED |
| CS-008 | P2GameInfoSingle.PostTravel | 载体从 pawn inventory 取回 + 起始库存插入 + 某库存取走 | CONFIRMED |
| CS-009 | DayBase.TakeInventoryFromPlayer | 源方解链 + 永久销毁（非转移） | CONFIRMED |
| CS-010 | DayBase.AddInStartingInventory | 目标方插入（起始库存） | CONFIRMED |
| CS-011 | P2Pawn.CreateInventory / CreateInventoryByClass | 生成 + 插入 + 验收 | CONFIRMED |
| CS-012 | P2Weapon.GiveTo | 武器给予（AllInventory） | CONFIRMED |
| CS-013 | P2PowerupInv.PickupFunction | 拾取验收（Activate/UsedUp 或 SelectedItem） | CONFIRMED |
| CS-014 | OwnedInv.ConsolidateItems | 去重合并 + 销毁（后转移完整性） | CONFIRMED |

**TRANSFER_OUTCOME_UNKNOWN：** 未有任何调用点被证实为完整的、守恒的跨层级转移结果；所有调用点均限于局部函数/局部对象/单次静态调用路径。

---

## 5. Transfer lifecycle（`03_INVENTORY_TRANSFER_LIFECYCLE.csv`）

仅建立可直接证明的 8 个阶段（ST-001..ST-008），未补造缺失阶段：

1. **pre-transfer ownership**（ST-001）：Inventory 项处于源 pawn 的链表中，`Owner` = 源 pawn。
2. **transfer initiation**（ST-002）：`CheckToTransferPlayerInventory`/`SendPlayerTo` 按 `bTakePlayerInventory` 做取走/保留决策。
3. **source detachment**（ST-003）：`DeleteInventory` 解链 + `SetOwner(None)`；`DetachFromPawn(Instigator)`；`TakeInventoryFromPlayer` 还额外 `Destroy()`（永久移除）。
4. **destination selection**（ST-004）：目标 pawn 为 `Player.Pawn`（SendPlayerTo）或 `MyPawn`（TravelPostAccept/PostTravel）。
5. **ownership reassignment**（ST-005）：`AddInventory` 执行 `NewItem.SetOwner(self)`，`Owner` 指向目标 pawn。
6. **destination inventory insertion**（ST-006）：`AddInventory` 追加至链表尾；`AddInStartingInventory`→`CreateInventoryByClass`→`GiveTo`；`SendPlayerTo` 中 `SpawnCopy`+`PickupFunction`。
7. **acceptance or rejection**（ST-007）：`PickupFunction`（`Activate()`/`UsedUp()` 可消耗；或 `SelectedItem = self`）；重复插入被 `AddInventory` 拒绝（返回 false）。
8. **post-transfer reference state**（ST-008）：`OwnedInv.TravelPostAccept` 通过标签重绑 `LegalOwner`；`PickupFunction` 刷新 `SelectedItem` 并通知 `Controller.InvChanged()`。

**未建立的阶段：** 端到端跨层级原子转移、全局守恒、指针身份保持，均未被证据支持，故不列为已建立阶段。

---

## 6. Owner reassignment

在 `AddInventory` 中为唯一的所有权重分配窗口：`NewItem.SetOwner(self)` 将 `Owner` 设为目标 pawn；`DeleteInventory` 中 `item.SetOwner(None)` 清除 owner。`OwnedInv.LegalOwner` 在 `TravelPostAccept` 通过 `UseTagToNearestActor(LegalOwnerTag,...)` 重绑，依赖目标层级存在标签目标。`Instigator` 在 `GiveTo` 中设为接收 pawn，用于后续 `DetachFromPawn(Instigator)`。

---

## 7. GameState carrier 的真实作用

`TheGameState` **不是** 通过序列化独立传输，而是作为一个 `Inventory` 项（`bTravel` 相关）通过 `Player.Pawn.AddInventory(TheGameState)` 放入玩家 pawn 的 inventory 链中，随 pawn 旅行；到达后在 `PostTravel` 中用 `GameState(PlayerPawn.FindInventoryType(GameStateClass))` 从 pawn inventory 中按类取回。`bTakePlayerInventory`（`var travel bool`）控制下一层级启动时是否取走玩家大部分库存，并被代际传递（`P2GameInfoSingle.uc:1863` `OldGS.bTakePlayerInventory`）。真实作用是“跨层级载体/状态承接”，而非被证明的指针恒等转移。

---

## 8. Travel/LoadMap 前后的 Inventory 处理

- **Travel 前（SendPlayerTo）：** 若 `bTakePlayerInventory && !bMaybePawnless`，对每个 `bForTransferOnly` 拾取执行 `SpawnCopy(Player.Pawn)` + `AnnouncePickup` + `Copy.PickupFunction(Player.Pawn)` + `SetRespawn()`（目标方侧生成副本并验收）；随后 `Player.Pawn.AddInventory(TheGameState)` 将 GameState 载体载入 pawn inventory；`TheGameState = none`（从 gameinfo 丢弃）；调用 `P2Player.PreTravel()` 和 `TheGameState.PreLevelChange()`；再通过 `BaseMod.super.SendPlayerTo` / `SendPlayerEx` 进行原生层级旅行。
- **Travel 后/到达（P2Player.TravelPostAccept → P2GameInfoSingle.PostTravel）：** `TheGameState = GameState(PlayerPawn.FindInventoryType(GameStateClass))` 从 pawn inventory 取回载体；`Days[0].AddInStartingInventory(PlayerPawn)` 向目标 pawn 插入起始库存；`Days[i].TakeInventoryFromPlayer(PlayerPawn)` 从目标 pawn 取走并销毁列表中的库存（永久移除，非转移）；`TheGameState.PostLevelChange(...)`。
- **LoadMap 守卫：** 与 PCE-WS-02 GUR-062 一致，守卫 `[ebp-0x48bc]` 语义已确认（非零启用全员 PostLoadGame 扫描），但精确 DWARF 本地名（`bLoadedSavedGame` 与 `MapParent` 别名 `fbreg -18628`）仍 `NOT_VERIFIABLE`；与库存转移无直接因果。

**Travel callback 的存在不等同于库存转移完成；`GameState` 载体中存在对象引用，不等同于对象在整个 travel 过程中保持相同指针身份。**

---

## 9. Pointer identity 是否可证明

**不可证明（NOT_VERIFIABLE）。**

- `GameState` 到达后按 `FindInventoryType(GameStateClass)` 按类重查，而非按原指针恢复。
- `SendPlayerTo` 中 `SpawnCopy` 生成的是新实例；`AddInStartingInventory` 中 `CreateInventoryByClass` 生成新实例；`TakeInventoryFromPlayer` 中 `Destroy()` 销毁实例。
- 没有任何 Inventory 项实例被证明在层级旅行中保持相同指针；pawn 实例本身在 `Player.Pawn` vs `MyPawn` 间是否为同一实例亦未验证。

---

## 10. Item loss / duplication / conservation（`05_TRANSFER_INTEGRITY_AND_LIMITATIONS.csv`）

| 声明 | 证据范围 | 状态 |
|------|----------|------|
| 重复插入被防护 | 局部函数 `AddInventory`（单个 pawn） | CONFIRMED（`if(Inv==NewItem) return false`） |
| OwnedInv 重复合并（金额合并、重复项销毁） | 局部对象 `OwnedInv.ConsolidateItems`（同类+同 LegalOwner+同 bPaidFor） | CONFIRMED |
| `TakeInventoryFromPlayer` 为永久移除非转移 | 局部函数（目标 pawn，按 TakeFromPlayerList） | CONFIRMED（`Destroy()`） |
| 金钱/弹药跨旅行守恒 | 全局/全部旅行路径 | NOT_VERIFIABLE（无全局守恒不变式） |
| 旅行前后库存成员集合相同 | 全局/全部旅行路径 | NOT_VERIFIABLE（有生成、销毁、按类重查） |
| 指针身份跨旅行保持 | 全局/全部旅行路径 | NOT_VERIFIABLE |
| 转移失败处理（拒绝拾取） | 局部调用点 | CONFIRMED（`AddInventory` 返回 false；消耗品 `UsedUp()`） |
| 库存项遗漏（不转移） | 局部/按列表（TakeFromPlayerList / PlayerInvList） | CONFIRMED（列表驱动的遗漏/销毁，非全局守恒） |

**不得从单个成功调用点推断完整守恒。** 所有全局守恒/成员一致性/指针身份声明均为 NOT_VERIFIABLE。

---

## 11. 未决问题

1. `UPendingLevel` 构造/填充的完整调用方/工厂路径（PCE-WS-02 已界定为边界，未追踪）。
2. `bTakePlayerInventory` 被置为 true 的具体层级/运行时触发点。
3. 跨层级指针身份（Inventory 项和 pawn 实例是否保持相同指针）。
4. 库存守恒不变式（金钱/弹药、成员集合前后是否相同）。
5. 端到端跨层级转移作为单一原子操作的可追踪流程。
6. 原生库存转移辅助函数（native helper）是否存在及其身份（GUR-061 原问题的“natively”部分未解决）。

---

## 12. 验证与 manifest（`07_PCE_WS03_VALIDATION.csv` + `MANIFEST.sha256`）

- 19 条验证项：17 PASS / 2 NOT_VERIFIABLE（VAL-007 指令地址不适用于脚本函数；VAL-015 全局守恒不可证） / 0 FAIL。
- 文件存在不等于机制正确；报告自证不等于独立验证。所有结论均锚定到已读取的反编译源与参考源，未进行游戏执行、`.usa` 访问、网络测试、新 UELib 提取、解析器修改、完整 CFG 重建或全量 ELF 反汇编导出。
- `MANIFEST.sha256` 覆盖前 8 个文件（报告 + 01-07 CSV），**排除自身**；目录恰好包含 9 个文件；manifest 覆盖的 8 个文件哈希均可验证。

---

## 13. Protected baseline

4/4 基线（数据库、ELF、Parser V2.1、WP03 反汇编）预校验与后检查均匹配，未修改任何原件。PCE-WS-01、PCE-WS-02 及其独立验收均保持冻结；Phase 3（WP01–WP04）保持行政关闭，`P3-AC-2026-12-10` 不变；89 条全局未解决证据寄存器保持 89 行，不作寄存器/状态编辑。未创建 WP05 或 Phase 3.3。

---

## 14. 是否需要额外授权

是。以下问题若需回答，需要超出本次“bounded read-only static analysis”授权的额外授权：
- 运行时观察（游戏执行/`.usa`/网络测试）以证实指针身份与库存守恒；
- 更深的数据流分析（全 CFG 或跨层级 inventory 序列化/恢复）以追踪端到端转移；
- 新 UELib 提取或解析器修改以定位 `UPendingLevel` 构造/填充的完整调用方；
- 对 `bTakePlayerInventory` 置位触发点的运行时定位。

本次静态研究在授权范围内已完成，结论为 `MECHANISM_PARTIAL`，保留全部未决项。

---

## 交付物清单（exactly 9 文件）

| # | 文件 | 说明 |
|---|------|------|
| 1 | `PCE_WS03_NATIVE_INVENTORY_TRANSFER_REPORT.md` | 本最终报告（14 项 + 完成状态 + 治理声明） |
| 2 | `01_INVENTORY_OWNERSHIP_MODEL.csv` | Inventory 所有权模型（9 模型，严格区分 5 种关系） |
| 3 | `02_INVENTORY_TRANSFER_CALLSITES.csv` | 库存转移调用点（14 个，CS-001..CS-014） |
| 4 | `03_INVENTORY_TRANSFER_LIFECYCLE.csv` | 库存转移生命周期（8 个阶段，ST-001..ST-008） |
| 5 | `04_TRAVEL_INVENTORY_DEPENDENCY.csv` | Travel-Inventory 依赖（9 个，DEP-001..DEP-009） |
| 6 | `05_TRANSFER_INTEGRITY_AND_LIMITATIONS.csv` | 转移完整性与局限（8 个检查，INT-001..INT-008） |
| 7 | `06_GUR061_MECHANISM_DISPOSITION.csv` | GUR-061 机制处置（9 层，DISP-01..DISP-09；整体 PARTIALLY_CONFIRMED → MECHANISM_PARTIAL） |
| 8 | `07_PCE_WS03_VALIDATION.csv` | 验证记录（19 项，17 PASS / 2 NOT_VERIFIABLE / 0 FAIL） |
| 9 | `MANIFEST.sha256` | 覆盖文件 1–8，排除自身 |

**治理声明：** Phase 3 保持行政关闭；WP01–WP04 历史状态不变；GUR-061 权威寄存器条目保持不变（OPEN_BLOCKED_BY_NATIVE / PRESERVED / Not reconstructed）；89 条寄存器不变；PCE-WS-02 及其独立验收保持封存；静态证据单独不确认任何运行时库存行为。
