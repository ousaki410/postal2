# 代码层第 5 步 — 89 条全局未决证据清账审计报告（CODE_UNRESOLVED_AUDIT_REPORT）

**分支：** `rebuild/stp-ucc-trial`　**基线 HEAD：** `3aa55c7c`　**日期：** 2026-12-26
**审计对象：** `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` 全部 89 条 GUR（GUR-001..GUR-089）
**交付物：** 本报告 + `code/CODE_UNRESOLVED_AUDIT_89.csv`（89 行逐项表，11 列）
**状态：** `ADVISORY_ONLY` — 清账表为建议口径，**权威 GUR 登记表未修改**；是否回写权威登记待用户拍板。

---

## 1. 只读声明与审计边界

- **铁律**：只读核对，未修改 `analysis/`（含 GUR 权威登记与 conformance 卡片）、`native/`、`runtime/`、`game/`、`rebuild/`、`ref/` 与 `code/` 已有封存文件（第 1–4 步报告/CSV 均保持原样）；仅新增 `code/CODE_UNRESOLVED_AUDIT_REPORT.md` 与 `code/CODE_UNRESOLVED_AUDIT_89.csv`。
- **不启动游戏**：本步未执行任何游戏进程，未读写/删除 `.usa` 原件；引用第 4 步授权副本 `/tmp/opencode/usa_step4/` 与运行时 1–7 步归档证据。`runtime/` 下 step7 未跟踪证据不提交。
- **证据分级沿用**：`符号表实锤` / `反汇编推断` / `脚本实锤（file:line）` / `包字节实读` / `实测` / `未验证`。每项判定在 CSV `evidence_sources` 中附报告名+章节/地址或 `file:line`，无证据不判闭。
- **不重开封存**：PCE-WS-01/02/03、GUR-061 静态研究与 Q1B 验收、运行时/原生/代码层各步报告的封存结论原文不改；后续全量普查对既有有界结论的覆盖，在对应行并列两口径并注明范围。

## 2. 方法、证据层索引与判定口径

### 2.1 证据层索引（报告名 → 覆盖 GUR）

| 层 | 主要证据 | 覆盖重点 |
|---|---|---|
| 权威与分类 | `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv`；`04_UNRESOLVED_REGISTER_CARDINALITY.csv`；`native/04_GUR89_NATIVE_TRIAGE_MAP.csv`；`analysis/post_closure/unresolved_evidence_triage/`（PCE-01 及 `03_EVIDENCE_FEASIBILITY_MATRIX.csv`） | 89 条原状态、F1–F6、59 WP UR↔GUR 映射、C1–C8 可行性分类、13 条 retained no-action |
| 原生 21 步 | `NATIVE_FNAME_REPORT.md` §4.1（016）；`NATIVE_DESTROY_REPORT.md` §5（017/021-027/087）；`NATIVE_SPAWN_REPORT.md` §5（018/026/087）；`NATIVE_CLIENTTRAVEL_REPORT.md` §5.1（017/023/027/059）；`NATIVE_TRAVEL_BRANCH_REPORT.md` §6.1/§7/§8（011/030/061/062/071）；`NATIVE_SAVE_SERIALIZE_REPORT.md` §6（001/006-008/047/050-052）；`NATIVE_ENGINE_SERIALIZE_REPORT.md` §5.1（001/047/051）；`NATIVE_POSTLOAD_REPORT.md` §5.1（004/032/058/085）；`NATIVE_SPAWNPLAYACTOR_REPORT.md` §5.1-§5.3（031/033/034/061/068）；`NATIVE_EXPORTTRAVEL_REPORT.md` §4.1/§4.2（043/061）；`NATIVE_PENDING_LEVEL_REPORT.md` §6（061/062）；`NATIVE_SETOWNER_REPORT.md` §5（061）；`NATIVE_SAVEGAME_TRIGGER_REPORT.md` §4.3-§6（009/010/047/050）；`NATIVE_GAMEINFO_MUTATOR_REPORT.md` §5.1（045/050）；`NATIVE_WEAPONS_TOKEN_REPORT.md` §4.1/§7（036/056/057/066/086）；`NATIVE_OPERATOR_PAIRING_REPORT.md` §4.1；`NATIVE_NPC_AI_REPORT.md` §4.1；`NATIVE_LOAD_IDENTITY_REPORT.md` §10（003/041/046/061/062/067/071）；`NATIVE_PAWN_DEATH_DROP_REPORT.md` §4.1（026/061/087） | 静态控制流、符号/地址、销毁与生成端、旅行分支与 token 全量映射 |
| 运行时 1–7 步 | `RUNTIME_LOADMAP_SEQ_REPORT.md` §3.1/§7（004/032/058）；`RUNTIME_TRAVEL_TRIGGER_REPORT.md` §2；`RUNTIME_DEATH_DROP_REPORT.md` §4（026/087）；`RUNTIME_TRAVEL_LIVE_REPORT.md` §0/§2.1-§2.5/§3/§4/§7（004/011/013/031/032/048/058/060/061/071/085）；`RUNTIME_SMOKE_REPORT.md:181`（045/050） | 实测旅行全链、guard=0/1、PostLoadGame、Save20/21 落盘与 ?load=、死亡覆盖层/回退 |
| 代码层 1–4 步 | `CODE_DEATH_DROP_REPORT.md` §5（026/087）；`CODE_GAMESTATE_TRAVEL_REPORT.md` §2-§4（001/043/047）；`CODE_PL_PACKAGES_REPORT.md`；`CODE_USA_PARSE_REPORT.md` §8/§8.1/§9（001/003/006/007/009/026/046/047/061/067/087）+ `code/usa_*.csv` | `.usa` UE1 包/export/import/names/tag 流逐字节实读、DropFrom/GameState travel 契约 |
| Post-closure | `PCE-WS-01/PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md`（073-076/083）；`PCE-WS-02/PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md` §5.1-§5.10（019/022/025/029/036/056/057/061/062/066/086）；`PCE-WS-03/PCE_WS03_NATIVE_INVENTORY_TRANSFER_REPORT.md` §1-§11（034/061）；`GUR-061_READONLY_STATIC_RESEARCH.md` §1-§5；`GUR_061_Q1B_FORMAL_ACCEPTANCE.md` §1-§5 | 有界原生 helper 映射、库存转移机制、GUR-061 PendingLevel 构造/Q1b 验收、语义索赔重映射 |
| 本次补核脚本源码 | `rebuild/`、`decompiled_functions/` 具体 `file:line`；`game/POSTAL 2/Maps` 实查 | 005/006/020/021/033/034/035/037/038/039/040/042/044/045/051/052/063/065 等 |

### 2.2 四类判定口径

- **已闭合**：权威行所问具体机制/数据/声明已有齐备静态源码、ELF/符号、存档包字节或实机证据，答案与范围明确；无证据不判闭。
- **部分进展**：已有证据把问题缩小到明确子范围或推翻原前提并给出新答案，但核心剩余项（全类覆盖、运行时守恒、精确回调顺序或 DWARF 本地名）仍未证。
- **仍开放**：核心缺口未消除，且受保护文档/授权/外部渲染器/寄存器 schema 边界限制，须另行授权或新增资源。
- **已失效**：历史前提/汇总陈述已被更正、替代或推翻（含 PCE-01 retained no-action 的 13 条档案记录）；保留历史可见性，不改写权威原件。

### 2.3 可解性口径（仅用于非已闭/已失效项）

`代码层可解`（纯静态源码/既有 .usa 副本/数据提取即可收尾）、`须运行时`（需实机观测或逐项清点与守恒验证）、`须编译`（须重编/恢复 DWARF 局部符号）、`须新授权`（受保护文档/范围/渲染器/登记 schema 需显式批准）；已闭/已失效项 `solvability` 同值便于筛选统计。

---

## 3. 计数总账与 conformance 对账

| 审计四类 | 条数 | 占比 |
|---|---:|---:|
| 已闭合 | 34 | 38.2% |
| 部分进展 | 31 | 34.8% |
| 仍开放 | 9 | 10.1% |
| 已失效 | 15 | 16.9% |
| **合计** | **89** | **100.0%** |

**可解性分布（89 行全表）**：已闭合 34；须运行时 24；代码层可解 6；须编译 1；须新授权 9；已失效 15。分项和 = 89（其中 31 条“部分进展”按剩余缺口分入须运行时 24、代码层可解 6、须编译 1）。
**下一批标记**：`next_batch_flag=YES` 共 14 条（代码层可解 6、须运行时 8）。

### 3.1 与权威 conformance 交叉对账（只读校验，全部一致）

- 89 = 59 WP 原始 UR + 30 global/errata-only；GUR-001..GUR-089 唯一且全覆盖。
- F 类计数：F1=13、F2=18、F3=7、F4=26、F5=20、F6=5，和 = 89；本表 `classification_code` 逐行继承权威登记。
- `runtime_required`：YES=15（GUR-002/004/012/013/031/032/048/049/058/059/060/071/079/084/085）、PARTIAL=2（GUR-027/043）、NO=72；`authorization_limited=YES` 5（GUR-002/047/050/078/084）。
- 审计四类 × F 类分布：

| 审计类 \ F 类 | F1 | F2 | F3 | F4 | F5 | F6 | 合计 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 已闭合 | 5 | 11 | 6 | 11 | 0 | 1 | 34 |
| 部分进展 | 6 | 7 | 1 | 15 | 0 | 2 | 31 |
| 仍开放 | 1 | 0 | 0 | 0 | 7 | 1 | 9 |
| 已失效 | 1 | 0 | 0 | 0 | 13 | 1 | 15 |
| **合计** | 13 | 18 | 7 | 26 | 20 | 5 | **89** |

### 3.2 GUR ↔ 原始 unresolved 编号对应关系

映射基准：`analysis/phase3/global_reconciliation_closure_readiness_conformance/04_UNRESOLVED_REGISTER_CARDINALITY.csv` 的 59 条 `WP_ITEM_MAP` + 30 条 `GLOBAL_ONLY`，CSV 自检逐行断言一致。

- WP01 `UR-01`..`UR-12` → `GUR-001`..`GUR-012`；`SG2-09` → `GUR-013`；`SG2-10` → `GUR-014`；`WP01 report` → `GUR-015`。
- WP02 `UR-01`..`UR-10` → `GUR-016`..`GUR-025`；`NL2 aggregate` → `GUR-026`；`PRI/GRI lifecycle` → `GUR-027`；`WP02 report` → `GUR-028`。
- WP03 `UR-01`..`UR-24` → `GUR-029`..`GUR-052`；`WP03 report line 9 / line 376` → `GUR-053`；`WP03-STALE-01/02` → `GUR-054`；`D14; ERR-T01..ERR-T10` → `GUR-055`。
- WP04 `UR-WP04-01`..`UR-WP04-13` → `GUR-056`..`GUR-068`；`D16` → `GUR-069`；`SV13; TB-04` → `GUR-070`；`D06; TB-09` → `GUR-071`；`ride_23` → `GUR-072`。
- GLOBAL/errata-only：`GUR-073`..`GUR-089`（PHASE2 49/15/20/75 claims 与 Integration C、PHASE3、ALL 聚合项、验证登记 schema、`.usa` 授权、跨 WP 时序、helper 家族、守恒、WP04 报告状态、历史 FAIL 台账），逐项 `original_ids` 见 CSV 第 2 列。

---

## 4. 89 条逐项清账摘要表

完整判定、闭合/缺口全文与建议口径见 `code/CODE_UNRESOLVED_AUDIT_89.csv`（同序 89 行）；下表给出每项原 ID、权威状态、四类判定、可解性与证据出处。

| GUR | 原 ID | F | 权威状态 | 审计判定 | 可解性 | 证据出处（报告+章节/地址/`file:line`） |
|---|---|---|---|---|---|---|
| GUR-001 | UR-01 | F2 | OPEN | **部分进展** | 代码层可解 | native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:214; native/NATIVE_ENGINE_SERIALIZE_REPORT.md §5.1:271-277; code/CODE_GAMESTATE_TRAVEL_REPORT.md §3-§4; code/CODE_USA_PARSE_REPORT.md §8:271 & §9:295 |
| GUR-002 | UR-02 | F6 | BLOCKED_BY_AUTHORIZATION | **已闭合** | 已闭合 | code/CODE_USA_PARSE_REPORT.md §8:271 / §8.1; code/usa_package_structure.csv; code/usa_exports_full.csv; code/usa_names_full.csv; code/usa_imports_full.csv; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §3.1-§3.2 |
| GUR-003 | UR-03 | F4 | OPEN | **部分进展** | 须运行时 | code/CODE_USA_PARSE_REPORT.md §6.2 / §8:272 / §9:293; native/NATIVE_LOAD_IDENTITY_REPORT.md §10:368; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.3:107-125 |
| GUR-004 | UR-04 | F1 | NOT_VERIFIABLE_STATIC | **已闭合** | 已闭合 | native/NATIVE_POSTLOAD_REPORT.md §5.1:332; runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §3.1/§7:175; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.5/§3.3/§7 |
| GUR-005 | UR-05 | F3 | OPEN | **已闭合** | 已闭合 | rebuild/Postal2Game/Classes/GameState.uc:353(bNoHolidays),:356(bNoEDWeapons),:486(TimeElapsed),:487(TimeStart); code/CODE_USA_PARSE_REPORT.md §8:271; code/usa_gamestate_properties.csv |
| GUR-006 | UR-06 | F2 | OPEN | **已闭合** | 已闭合 | code/CODE_USA_PARSE_REPORT.md §8:105/164/261/273 & §9:298; rebuild/Postal2Game/Classes/GameState.uc:367/:1677-1678; rebuild/Postal2Game/Classes/P2Player.uc:175/:4270; rebuild/GameTypes/Classes/DudePlayer.uc:284-296/:310; rebuild/GameTypes/Classes/DudePlayer.uc:296(PostLoadGame) |
| GUR-007 | UR-07 | F3 | OPEN | **部分进展** | 代码层可解 | code/CODE_USA_PARSE_REPORT.md §8:274 & §9:294; native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:216; code/usa_exports_full.csv |
| GUR-008 | UR-08 | F4 | OPEN | **部分进展** | 须运行时 | native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:217; rebuild/Postal2Game/Classes/GameState.uc:164/170/173/:1060-1065/:1225-1241/:1350-1403/:1456-1466; code/CODE_GAMESTATE_TRAVEL_REPORT.md §3.4-§4 |
| GUR-009 | UR-09 | F2 | OPEN | **部分进展** | 须运行时 | native/NATIVE_SAVEGAME_TRIGGER_REPORT.md §4.3:205-228 & §7:337; rebuild/Postal2Game/Classes/P2Pawn.uc(PreSaveGame KParamsTrans=KParams; KParams=None); code/CODE_USA_PARSE_REPORT.md §8:275 & §9:296 |
| GUR-010 | UR-10 | F2 | OPEN | **部分进展** | 须运行时 | native/NATIVE_SAVEGAME_TRIGGER_REPORT.md §5:232-257 & §7:338; native/NATIVE_SPAWNPLAYACTOR_REPORT.md §5.2:336 |
| GUR-011 | UR-11 | F4 | OPEN | **已闭合** | 已闭合 | native/NATIVE_TRAVEL_BRANCH_REPORT.md §6.1/§7:391/§8; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.5/§3.3 |
| GUR-012 | UR-12 | F1 | NOT_VERIFIABLE_STATIC | **部分进展** | 须运行时 | runtime/RUNTIME_DEATH_DROP_REPORT.md §4:164-180; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §4.1/§4.2; runtime/RUNTIME_TRAVEL_TRIGGER_REPORT.md §2; native/NATIVE_TRAVEL_BRANCH_REPORT.md §7 |
| GUR-013 | SG2-09 | F1 | UNRESOLVED | **已闭合** | 已闭合 | runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §3.1-§3.3 / §7; code/CODE_USA_PARSE_REPORT.md §8; native/NATIVE_TRAVEL_BRANCH_REPORT.md §6.1 |
| GUR-014 | SG2-10 | F5 | WITHDRAWN_AS_ORDER_CLAIM | **已失效** | 已失效 | analysis/post_closure/unresolved_evidence_triage/POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md §retained(13); 06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv 行 GUR-014; native/04_GUR89_NATIVE_TRIAGE_MAP.csv |
| GUR-015 | WP01 report | F5 | SUPERSEDED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-015; native/04_GUR89_NATIVE_TRIAGE_MAP.csv |
| GUR-016 | UR-01 | F3 | OPEN | **已闭合** | 已闭合 | native/NATIVE_FNAME_REPORT.md §4.1:238 & §5:276; native/NATIVE_DESTROY_REPORT.md §5:402 |
| GUR-017 | UR-02 | F4 | OPEN | **部分进展** | 须运行时 | native/NATIVE_DESTROY_REPORT.md §5:403; native/NATIVE_CLIENTTRAVEL_REPORT.md §5.1:325 & §6:374; native/NATIVE_SAVE_SERIALIZE_REPORT.md 销毁链 |
| GUR-018 | UR-03 | F4 | OPEN | **已闭合** | 已闭合 | native/NATIVE_SPAWN_REPORT.md §5:379 & §6:430; native/NATIVE_REGISTRY_REPORT.md T20-07 |
| GUR-019 | UR-04 | F2 | OPEN | **已闭合** | 已闭合 | analysis/post_closure/native_helper_mapping/PCE-WS-02/PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.2:133 & §5.1:121; native/01_NATIVE_DECL_RECONCILIATION_490.csv:362; native/NATIVE_DESTROY_REPORT.md §5 |
| GUR-020 | UR-05 | F4 | OPEN | **已闭合** | 已闭合 | rebuild/Engine/Classes/GameReplicationInfo.uc:139; rebuild/Engine/Classes/PlayerReplicationInfo.uc:102; decompiled_functions/postal2__Engine__892b95e71d76/PlayerReplicationInfo/Destroyed.uc:16; ELF nm/strings 无 RemovePRI 原生符号 |
| GUR-021 | UR-06 | F3 | OPEN | **已闭合** | 已闭合 | rebuild/Engine/Classes/Actor.uc:959; rebuild/UWeb/Classes/WebServer.uc:104-107; native/NATIVE_DESTROY_REPORT.md §5:404 |
| GUR-022 | UR-07 | F2 | OPEN | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.3:139-147 & §6:226; ULevel::DestroyActor 窗口 0x081f0e55-0x081f0e8e; FName 全局 0x086373d0 = LostChild |
| GUR-023 | UR-08 | F4 | OPEN | **已闭合** | 已闭合 | native/NATIVE_CLIENTTRAVEL_REPORT.md §5.1:325 & §6:374; native/NATIVE_DESTROY_REPORT.md §5:406 |
| GUR-024 | UR-09 | F4 | OPEN | **部分进展** | 须运行时 | native/NATIVE_DESTROY_REPORT.md §5:407/:490; native/NATIVE_CLIENTTRAVEL_REPORT.md §5.1:325 |
| GUR-025 | UR-10 | F2 | OPEN | **部分进展** | 代码层可解 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.4:150-160 & §6:227 & §7:240; AActor::Destroy 0x0818c2b0，循环 0x0818c304-0x0818c390 |
| GUR-026 | NL2 aggregate | F4 | 0_OF_30_PROVEN | **部分进展** | 代码层可解 | native/NATIVE_DESTROY_REPORT.md §5:409/:490; native/NATIVE_SPAWN_REPORT.md §5:380; native/NATIVE_PAWN_DEATH_DROP_REPORT.md §4.1:194; runtime/RUNTIME_DEATH_DROP_REPORT.md §4:164-172; code/CODE_DEATH_DROP_REPORT.md §5:261; code/CODE_USA_PARSE_REPORT.md §8:276 |
| GUR-027 | PRI/GRI lifecycle | F4 | CONDITIONAL_UNRESOLVED | **部分进展** | 须运行时 | native/NATIVE_DESTROY_REPORT.md §5:410; native/NATIVE_CLIENTTRAVEL_REPORT.md §5.1:326; native/NATIVE_INVENTORY_REPORT.md §7:362; rebuild/Engine/Classes/PlayerReplicationInfo.uc:102 |
| GUR-028 | WP02 report | F5 | SUPERSEDED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-028; native/04_GUR89_NATIVE_TRIAGE_MAP.csv |
| GUR-029 | UR-01 | F2 | OPEN_BLOCKED_BY_DECOMPILER | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.5:163-180 & §6:225; native/NATIVE_WEAPONS_TOKEN_REPORT.md §4.1:263 |
| GUR-030 | UR-02 | F2 | OPEN_BLOCKED_BY_NATIVE | **已闭合** | 已闭合 | native/NATIVE_TRAVEL_BRANCH_REPORT.md §6.1:377-392 & §7:392; rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:2287/2296/2339; rebuild/Postal2Game/Classes/P2GameInfo.uc:323/328; rebuild/GameTypes/Classes/FPSGameInfo.uc:137/159 |
| GUR-031 | UR-03 | F1 | OPEN_BLOCKED_BY_NATIVE | **部分进展** | 须运行时 | native/NATIVE_SPAWNPLAYACTOR_REPORT.md §2.2/§5.1:326; native/NATIVE_TRAVEL_BRANCH_REPORT.md §7:402; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.1/§2.2 |
| GUR-032 | UR-04 | F1 | OPEN_BLOCKED_BY_NATIVE | **部分进展** | 须运行时 | native/NATIVE_POSTLOAD_REPORT.md §5.1:333/§4:129-148; native/NATIVE_TRAVEL_BRANCH_REPORT.md §6/§7; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.5; runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §7:174 |
| GUR-033 | UR-05 | F4 | OPEN_BLOCKED_BY_NATIVE | **已闭合** | 已闭合 | rebuild/Postal2Game/Classes/GameState.uc:2033; rebuild/Postal2Game/Classes/Telepad.uc:95-96/:101/:104-106/:116-130/:148-169; native/NATIVE_SPAWNPLAYACTOR_REPORT.md §5.1:327（原生口径并列） |
| GUR-034 | UR-06 | F4 | OPEN_BLOCKED_BY_NATIVE | **已闭合** | 已闭合 | rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:4287/:4872/:4826/:4862/:2371-2379/:2613; decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerToJail.uc:26; PCE_WS03_NATIVE_INVENTORY_TRANSFER_REPORT.md §2/§5/§8; native/NATIVE_SPAWNPLAYACTOR_REPORT.md §5.1:328（原生口径并列） |
| GUR-035 | UR-07 | F3 | OPEN_BLOCKED_BY_DATA | **已闭合** | 已闭合 | rebuild/Postal2Game/Classes/GameState.uc:358(var travel bool bStartDayPostTravel),:359(var travel int StartDay); rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:986/:2079/:2086/:2094; native/NATIVE_INVENTORY_REPORT.md §6 |
| GUR-036 | UR-08 | F2 | OPEN_BLOCKED_BY_DECOMPILER | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.6:184 & §5.1:125; native/NATIVE_WEAPONS_TOKEN_REPORT.md §4.1:263 & §7:309 |
| GUR-037 | UR-09 | F2 | OPEN_BLOCKED_BY_DATA | **已闭合** | 已闭合 | rebuild/FPSGame/Classes/FPSGameState.uc:33-43(PersistentWeaponInfo),:46-58(PersistentPowerupInfo); rebuild/Postal2Game/Classes/P2WeaponPickup.uc:151/:165; rebuild/Postal2Game/Classes/P2PowerupPickup.uc:153/:169; rebuild/Postal2Game/Classes/WeaponTravelInv.uc:13; rebuild/Postal2Game/Classes/PowerupTravelInv.uc:13 |
| GUR-038 | UR-10 | F3 | OPEN_BLOCKED_BY_DATA | **已闭合** | 已闭合 | rebuild/Postal2Game/Classes/DayBase.uc:53-56(:53 PlayerInvList,:54 TakeFromPlayerList); rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:297(var() array<LoadoutList> LoadoutDays); rebuild/GameTypes/Classes/GameSinglePlayer.uc:856-1001(53 行条目)/:1042-1048(LoadoutDays[0..6]); rebuild/GameTypes/Classes/AWGameSP.uc:97-117(10 行); rebuild/GameTypes/Classes/EmptyGameInfo.uc:110-113; rebuild/GameTypes/Classes/GameSinglePlayerDemo.uc:210-218; rebuild/WorkshopSample/Classes/ErrandDemoGame.uc:154-166; rebuild/WorkshopSample/Classes/SampleWorkshopGameInfo.uc:29-30; rebuild/WorkshopSample/Classes/SandboxGame.uc:241-242; rebuild/GameTypes/Classes/AWGameSPFinal.uc:107; rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:297/:5347-5374(GetLoadOut) |
| GUR-039 | UR-11 | F3 | OPEN_BLOCKED_BY_DATA | **已闭合** | 已闭合 | rebuild/GameTypes/Classes/GameSinglePlayer.uc:1022-1025; rebuild/GameTypes/Classes/EmptyGameInfo.uc:124-127; rebuild/GameTypes/Classes/AWGameSP.uc:92/:109/:121-124; rebuild/GameTypes/Classes/AWPGameInfo.uc:176-177; "game/POSTAL 2/Maps" 目录实查 |
| GUR-040 | UR-12 | F4 | OPEN_BLOCKED_BY_DATA | **已闭合** | 已闭合 | rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:191-192(声明),:2499-2500(读者 DisplayMapCrossOut),:2826-2827(写者) |
| GUR-041 | UR-13 | F4 | OPEN_BLOCKED_BY_DATA | **部分进展** | 须运行时 | native/NATIVE_LOAD_IDENTITY_REPORT.md §10:369; code/CODE_USA_PARSE_REPORT.md §6.2 |
| GUR-042 | UR-14 | F4 | OPEN | **部分进展** | 须运行时 | rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:608-621(IncrementDay),:2065-2157(PostTravel 日提交),:2553/:2566/:2637/:2495/:3333/:3390; rebuild/Postal2Game/Classes/GameState.uc:225; rebuild/GameTypes/Classes/ACTION_NextDayNoSend.uc:12 |
| GUR-043 | UR-15 | F4 | OPEN_BLOCKED_BY_NATIVE | **已闭合** | 已闭合 | native/NATIVE_EXPORTTRAVEL_REPORT.md §0:25 & §4.1:274 & §7:339; native/NATIVE_TRAVEL_BRANCH_REPORT.md §8; rebuild/Postal2Game/Classes/P2Pawn.uc:52(var (PawnAttributes) travel float Armor); code/CODE_GAMESTATE_TRAVEL_REPORT.md §1.3/§2 |
| GUR-044 | UR-16 | F4 | OPEN | **部分进展** | 须运行时 | rebuild/Postal2Game/Classes/GameState.uc:164/170/173/:1060-1065/:886-901/:1225-1241/:1350-1403/:1456-1466; code/CODE_USA_PARSE_REPORT.md §8; native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:217 |
| GUR-045 | UR-17 | F4 | OPEN | **部分进展** | 须运行时 | rebuild/GameTypes/Classes/AWPGameInfo.uc:70-98/:168-177; rebuild/GameTypes/Classes/AWGameSP.uc:85-124; rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:326/:358-396; native/NATIVE_GAMEINFO_MUTATOR_REPORT.md §5.1:262 & §6:314; runtime/RUNTIME_SMOKE_REPORT.md:181 |
| GUR-046 | UR-18 | F4 | OPEN_BLOCKED_BY_NATIVE | **部分进展** | 须运行时 | code/CODE_USA_PARSE_REPORT.md §8:277 & §9:293; native/NATIVE_LOAD_IDENTITY_REPORT.md §10:370; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.3:107-125 |
| GUR-047 | UR-19 | F6 | HANDED_OFF_TO_WP01 | **部分进展** | 代码层可解 | native/NATIVE_ENGINE_SERIALIZE_REPORT.md §5.1:273/§5.2; native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:218; code/CODE_USA_PARSE_REPORT.md §8:278; code/usa_gamestate_properties.csv; code/CODE_GAMESTATE_TRAVEL_REPORT.md §3-§4 |
| GUR-048 | UR-20 | F1 | NOT_VERIFIABLE_WITHOUT_RUNTIME | **已闭合** | 已闭合 | runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §0/§2.1/§2.2/§7; runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §3.1 |
| GUR-049 | UR-21 | F1 | OPEN | **部分进展** | 须运行时 | runtime/RUNTIME_DEATH_DROP_REPORT.md §4:164-182; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §4.1/§4.2; code/CODE_DEATH_DROP_REPORT.md §5:262 |
| GUR-050 | UR-22 | F6 | HANDED_OFF_TO_WP01 | **部分进展** | 须运行时 | native/NATIVE_SAVEGAME_TRIGGER_REPORT.md §6:267-290 & §7:340; native/NATIVE_GAMEINFO_MUTATOR_REPORT.md §5.1:263; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §3.1-§3.2 |
| GUR-051 | UR-23 | F2 | OPEN_BLOCKED_BY_DATA | **部分进展** | 代码层可解 | rebuild/Postal2Game/Classes/GameState.uc(121 个 var travel 字段); rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:1820-1932(ConvertToNewGameState),:1937/:1997; native/NATIVE_ENGINE_SERIALIZE_REPORT.md §5.1:274; native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:220 |
| GUR-052 | UR-24 | F4 | OPEN | **部分进展** | 须运行时 | rebuild/Postal2Game/Classes/GameState.uc:108(var travel int MoneySpent); rebuild/Inventory/Classes/MoneyInv.uc:20/:45(CheckToPayInterest); rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:1840; code/CODE_USA_PARSE_REPORT.md §8; native/NATIVE_SAVE_SERIALIZE_REPORT.md §6:221 |
| GUR-053 | WP03 report line 9 / line 376 | F5 | SUPERSEDED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-053; native/04_GUR89_NATIVE_TRIAGE_MAP.csv |
| GUR-054 | WP03-STALE-01; WP03-STALE-02 | F5 | HISTORICAL_MANIFEST_STALE | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-054; PCE-WS-01 报告 §G09 |
| GUR-055 | D14; ERR-T01..ERR-T10 | F5 | CORRECTED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-055; native/NATIVE_INVENTORY_REPORT.md §6; rebuild/Postal2Game/Classes/GameState.uc:1060-1065 |
| GUR-056 | UR-WP04-01 | F2 | OPEN_BLOCKED_BY_DECOMPILER | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.7:188 & §5.1:126; native/NATIVE_WEAPONS_TOKEN_REPORT.md §4.1:264 & §7:309 |
| GUR-057 | UR-WP04-02 | F2 | OPEN_BLOCKED_BY_DECOMPILER | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.5:163-180 & §5.1:127; native/NATIVE_WEAPONS_TOKEN_REPORT.md §4.1:265 |
| GUR-058 | UR-WP04-03 | F1 | OPEN_BLOCKED_BY_NATIVE | **已闭合** | 已闭合 | runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §3.1/§7:173/:237; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.1/§2.5/§3.3; native/NATIVE_POSTLOAD_REPORT.md §5.1:334 |
| GUR-059 | UR-WP04-04 | F1 | OPEN_BLOCKED_BY_NATIVE | **部分进展** | 须运行时 | native/NATIVE_CLIENTTRAVEL_REPORT.md §5.1:319-329 & §6:374; native/NATIVE_TRAVEL_BRANCH_REPORT.md §8 |
| GUR-060 | UR-WP04-05 | F1 | NOT_VERIFIABLE_WITHOUT_RUNTIME | **已闭合** | 已闭合 | runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §0/§2.1/§2.2/§7; runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §3.1 |
| GUR-061 | UR-WP04-06 | F2 | OPEN_BLOCKED_BY_NATIVE | **部分进展** | 须运行时 | analysis/post_closure/gur_061_static_research/GUR-061_READONLY_STATIC_RESEARCH.md §1-§5; analysis/post_closure/independent_acceptance/GUR-061-Q1B/GUR_061_Q1B_FORMAL_ACCEPTANCE.md §1-§5; PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.8/§7; PCE_WS03_NATIVE_INVENTORY_TRANSFER_REPORT.md §2/§7/§9/§10/§11; native/NATIVE_PENDING_LEVEL_REPORT.md §6:211-218; native/NATIVE_SETOWNER_REPORT.md §5.1-§5.2; native/NATIVE_TRAVEL_BRANCH_REPORT.md §7; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.3:107-125/§7; code/CODE_USA_PARSE_REPORT.md §8:279/§8.1:283-292 |
| GUR-062 | UR-WP04-07 | F2 | OPEN_BLOCKED_BY_DATA | **部分进展** | 须编译 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.9:203-213 & §7:242; native/NATIVE_TRAVEL_BRANCH_REPORT.md §6:276 & §7:394; native/NATIVE_POSTLOAD_REPORT.md §4:129-148; native/NATIVE_PENDING_LEVEL_REPORT.md §6:219-220; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.5 |
| GUR-063 | UR-WP04-08 | F4 | OPEN | **部分进展** | 须运行时 | rebuild/Postal2Game/Classes/P2GameInfoSingle.uc:608-621/:2065-2157/:2553/:2566/:2637; rebuild/Postal2Game/Classes/GameState.uc:225; rebuild/GameTypes/Classes/ACTION_NextDayNoSend.uc:12 |
| GUR-064 | UR-WP04-09 | F5 | OPEN_DOCUMENTATION_DISCREPANCY | **仍开放** | 须新授权 | 06 CSV GUR-064; native/NATIVE_INVENTORY_REPORT.md §6 C3; rebuild/Postal2Game/Classes/GameState.uc:1060-1065; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md GUR-055 vs GUR-064 边界 |
| GUR-065 | UR-WP04-10 | F4 | OPEN_BLOCKED_BY_DATA | **已闭合** | 已闭合 | gdb ptype ENetRole / ETravelType; rebuild/Engine/Classes/Actor.uc:97-104(enum ENetRole),:621-626(enum ETravelType); native/NATIVE_INVENTORY_REPORT.md §6 |
| GUR-066 | UR-WP04-11 | F2 | OPEN_BLOCKED_BY_DECOMPILER | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.10:215-219 & §5.1:130; native/NATIVE_WEAPONS_TOKEN_REPORT.md §4.1:266 & §7:303/§7:309; native/NATIVE_OPERATOR_PAIRING_REPORT.md §4.1:224; native/NATIVE_NPC_AI_REPORT.md §4.1:221 |
| GUR-067 | UR-WP04-12 | F4 | OPEN_BLOCKED_BY_NATIVE | **部分进展** | 须运行时 | code/CODE_USA_PARSE_REPORT.md §8:280 & §9:293; native/NATIVE_LOAD_IDENTITY_REPORT.md §10:373; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.3 |
| GUR-068 | UR-WP04-13 | F4 | OPEN_BLOCKED_BY_NATIVE | **已闭合** | 已闭合 | native/NATIVE_SPAWNPLAYACTOR_REPORT.md §2.2/§3.1-§3.2/§5.1:329; native/NATIVE_TRAVEL_BRANCH_REPORT.md §7:402 |
| GUR-069 | D16 | F1 | NOT_VERIFIABLE | **仍开放** | 须新授权 | 06 CSV GUR-069; native/NATIVE_INVENTORY_REPORT.md §6 C7; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md |
| GUR-070 | SV13; TB-04 | F5 | REMEDIATED_BY_SCOPE_CORRECTION | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-070; native/04_GUR89_NATIVE_TRIAGE_MAP.csv |
| GUR-071 | D06; TB-09 | F4 | PARTIAL | **已闭合** | 已闭合 | native/NATIVE_TRAVEL_BRANCH_REPORT.md §6.1/§7:395; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.5/§3.3/§7 |
| GUR-072 | ride_23 | F5 | NOT_VERIFIED | **仍开放** | 须新授权 | 06 CSV GUR-072; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md; native/NATIVE_INVENTORY_REPORT.md §6 C3 |
| GUR-073 | 49 claims | F5 | UNMAPPED_ID_COLLISION | **仍开放** | 须新授权 | analysis/post_closure/semantic_claim_remapping/PCE-WS-01/PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md |
| GUR-074 | 15 claims | F5 | UNMAPPED_NO_REGISTER_ROW | **仍开放** | 须新授权 | PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md |
| GUR-075 | CLM-0047; CLM-0048; CLM-0058..CLM-0075 | F5 | ABSENT | **仍开放** | 须新授权 | PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md |
| GUR-076 | 75 claims vs 55 register rows | F5 | PARTIAL | **仍开放** | 须新授权 | PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md |
| GUR-077 | Integration C 406/164/75 | F5 | DIFFERENT_UNITS | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-077 |
| GUR-078 | Phase 3.3 / WP05 | F6 | NOT_AUTHORIZED | **仍开放** | 须新授权 | 06 CSV GUR-078; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md C6 |
| GUR-079 | Aggregate | F1 | 0_RUNTIME_VERIFIED | **已失效** | 已失效 | runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §3.1/§7; runtime/RUNTIME_DEATH_DROP_REPORT.md §4; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §0/§7; runtime/RUNTIME_TRAVEL_TRIGGER_REPORT.md; runtime/RUNTIME_SMOKE_REPORT.md |
| GUR-080 | SaveGame executive binding | F5 | CORRECTED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-080 |
| GUR-081 | 89/50/58 evidence totals | F5 | SUPERSEDED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-081 |
| GUR-082 | 22/28/37/6 validation totals | F5 | SUPERSEDED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-082 |
| GUR-083 | 5 CSV files | F5 | NONCONFORMANT_SCHEMA | **仍开放** | 须新授权 | analysis/post_closure/semantic_claim_remapping/PCE-WS-01/PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md |
| GUR-084 | .usa | F6 | NOT_AUTHORIZED | **已失效** | 已失效 | code/CODE_USA_PARSE_REPORT.md §0/§8/§8.1; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §3.1-§3.3; 06 CSV GUR-084 |
| GUR-085 | Cross-WP ordering | F1 | NOT_VERIFIABLE | **部分进展** | 须运行时 | native/NATIVE_POSTLOAD_REPORT.md §5.1:336; runtime/RUNTIME_LOADMAP_SEQ_REPORT.md §3.1/§7; runtime/RUNTIME_TRAVEL_LIVE_REPORT.md §2.1/§2.5/§3.3/§7 |
| GUR-086 | __NFUN_* family | F2 | OPEN_BLOCKED_BY_DECOMPILER | **已闭合** | 已闭合 | PCE_WS02_NATIVE_HELPER_MAPPING_REPORT.md §5.10:215-219 & §5.1:131; native/NATIVE_WEAPONS_TOKEN_REPORT.md §4.1:267 & §7:303/§7:309; native/NATIVE_OPERATOR_PAIRING_REPORT.md §4.1:225 |
| GUR-087 | Conservation/lifecycle | F4 | PARTIAL | **部分进展** | 须运行时 | native/NATIVE_DESTROY_REPORT.md §5:411/:487; native/NATIVE_SPAWN_REPORT.md §5:380; native/NATIVE_PAWN_DEATH_DROP_REPORT.md §4.1:196; runtime/RUNTIME_DEATH_DROP_REPORT.md §4:164-172; code/CODE_DEATH_DROP_REPORT.md §5:262; code/CODE_USA_PARSE_REPORT.md §8:281 & §9:297 |
| GUR-088 | WP04 report acceptance | F5 | PARTIAL | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-088; native/04_GUR89_NATIVE_TRIAGE_MAP.csv |
| GUR-089 | D13; D14; SV13; SV06; SV10; SV11; AUD-V20; AUD-V21 | F5 | HISTORICAL_FAILS_RETAINED | **已失效** | 已失效 | POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md retained(13); 06 CSV GUR-089 |

---

## 5. 关键判定与口径并列说明

### 5.1 已闭合（34 条）的证据要点

- **GUR-002**（UR-02）：存在性与内容已由授权副本实读与实机落盘回答：~/.lgp/postal2/Save/Save20.usa、Save21.usa 存在（run5/run6 大小/mtime/sha256 归档）；副本 /tmp/opencode/usa_step4/ 解析出 UE1 包结构、export/import/name 表与 GameState/player/Inventory 核心属性字节。范围仅限两份授权副本，原件未修改。
- **GUR-004**（UR-04）：真实读档后 PostLoadGame 执行且成功已实测：run5 死亡自动回退与两次 F8、run6 F8 共 4 例，锚点 TravelInfo_consume→GUARD_write_1→PostLoadGame_dispatch GUARD=1，日志 LoadMap ..\Save\Save20.usa?...&load → PostTravel(): Loaded a saved game (using the loaded GameState)，截图恢复可玩画面；启动期 guard=0 不派发亦实测。
- **GUR-005**（UR-05）：四项声明均在 GameState.uc 实查为 var travel 字段；TimeElapsed/TimeStart 在 Save20.usa tag 流实读（Save20 TimeElapsed=55.24309539794922、TimeStart=(228290, 56150, 759)）。原“SQLite property extraction 缺席”属提取覆盖缺口，非源码缺失。
- **GUR-006**（UR-06）：回答“序列化/重建/默认”：AWDudePlayer tag 流无 CurrentClothes；AWGameState.CurrentClothes 以 ObjectProperty 类引用 Inventory.DudeClothesInv 落盘（非实例），GameState.PostTravel 在 !bPreGameMode && !bFirstLevelOfDay 时赋给 p2p.CurrentClothes 并调用 p2p.SetClothes；P2Player.SetClothes 为 STUB，实际由 DudePlayer.SetClothes→ChangeToNewClothes 重建 mesh/bolton，DudePlayer.PostLoadGame 再调 SetClothes(CurrentClothes)。
- **GUR-011**（UR-11）：?load= URL→包/文件映射静态与运行时双重闭合：Browse GetOption("load=")→%s\Save%i.usa?load→FURL→LoadMap vcall @0x81d3d3c；step6 实测 Browse ...?load=20→LoadMap ..\Save\Save20.usa?...&load。
- **GUR-013**（SG2-09）：Save20/Save21 真实生成于 ~/.lgp/postal2/Save/（Save21 autosave、Save20 QuickSave），?load=20 读档成功并恢复可玩画面；两存档副本内容已由代码层第 4 步解析。
- **GUR-016**（UR-01）：FName index 0x13d 静态解码为 EndState（硬编码名表 0x08460c84 + addr2line 0x81f0b0f=UObject::eventEndState 双重佐证）；并更正 T20-06 将 Destroyed 误指 0x13d。
- **GUR-018**（UR-03）：execSpawn（0x08281090，index 278）经 GNatives[278] 注册，本体由 Level vtable+0xb4 调用 ULevel::SpawnActor（0x081f20a0），静态桥接确认（是）。
- **GUR-019**（UR-04）：__NFUN_530__ = AController::execRemoveController（native(530)，GNatives 注册 0x08112426→GRegisterNative slot 0x0855a6c4→0x081badd0）；Controller.Destroyed 第 17 行即 RemoveController 清理调用。
- **GUR-020**（UR-05）：脚本全树 RemovePRI 唯一直接调用者为 PRI.Destroyed（GRI.RemovePRI(self)），定义于 GameReplicationInfo.uc:139；原生 ELF 无同名符号/直接导出调用。脚本层穷举 xref 已闭合。
- **GUR-021**（UR-06）：原“未定位脚本 handler”前提被真实源码推翻：Actor.uc:959 声明 event LostChild(Actor Other)，WebServer.uc:104 覆写 event LostChild(Actor C) 并 :106 Super.LostChild(C)、:107 ConnectionCount--。
- **GUR-022**（UR-07）：LostChild 派发 out-param 为被销毁 Actor 本身（[esp+0x34]=ebx @0x081f0e55），receiver 为 Actor->Owner（esi←[ebx+0x74] @0x081f0cb5），经 FindFunctionChecked+vtable+0x14 ProcessEvent。
- **GUR-023**（UR-08）：PostScriptDestroyed（vtable+0xb0）调用点 0x81f0b5c，守卫完全坐实：!bDeleted（test BYTE[ebx+0x28],0x10 @0x81f0b2d）&& Class 有效（test [ebx+0xc] @0x81f0b3a）&& 某位 clear（0x81f0b48-4f）。
- **GUR-029**（UR-01）：DudePlayer.TravelPostAccept line 16 复合谓词完全重建：checkg==None || checkg.TheGameState==None || (checkg.TheGameState.bFirstLevelOfDay && !checkg.bLoadedSavedGame)；132=|| 左结合，114=对象==，130=&&，129=!；内层第一关项确为 bFirstLevelOfDay && !bLoadedSavedGame，但整支还含两个外层空守卫。
- **GUR-030**（UR-02）：全 ELF 无 SendPlayerEx 原生符号；三处均为脚本包装，最终由 FPSGameInfo.SendPlayerEx 调 player.ClientTravel(URL, TRAVEL_Relative, bTravelItems) 进入原生 execClientTravel 0x0827e5c0→SetClientTravel 0x081d6320→Tick→Browse，?load= 解析在原生 Browse GetOption("load=")。问题前提“native super.SendPlayerEx”不成立。
- **GUR-033**（UR-05）：权威行问题（谁调用 SavePawnForTeleport、相对 Telepad.Touch 时机）脚本静态闭合：Touch(:70)→SaveNearbyPawns(:95→:130)、Touch→SaveAnimalFriends(:96→:168)、Touch→MyLinkpad.SaveNearbyPawns(:101→:130)，均在 SendPlayerLevelTransition(:104-106) 之前。注意 native 第 8 步把 GUR-033 另记为 Travel 回调派发顺序（该口径为部分/须运行时）。
- **GUR-034**（UR-06）：权威行问题（谁调用 CheckToTransferPlayerInventory、是否在 jail/travel 运行）静态闭合：唯一调用点 P2GameInfoSingle.uc:4872，位于 auto state StartUp(:4826) Begin:(:4862) 内 RemoveGottenPickups 后、PrepPlayerStartup 前；SendPlayerToJail.uc:26 在 SendPlayerTo 前置 bTakePlayerInventory=true；PCE-WS-03 §2/§5/§8 确认极性（false 销毁 transfer-only 拾取物，true 写入持久化拾取物并从 pawn 移除）。注意 native 第 8 步将 034 另记为 LoadMap travel actor 接受/拒绝（静态分支闭合）。
- **GUR-035**（UR-07）：bStartDayPostTravel 与 StartDay 确为 GameState 的 var travel 字段（前者“从选定日开始新游戏”，后者“保存起始日编号”），并在 PostTravel/NewGame 读取。SQLite 提取缺席前提已破。
- **GUR-036**（UR-08）：七个命名 token 全部静态解析并双重核对：130=&&、114=对象==、119=对象!=、129=!、154=int==、279=AActor::execDestroy、281=IsInState（另 313=DynamicActors）；14-token 复核与 187/187 全量普查 0 冲突。
- **GUR-037**（UR-09）：PersistentSave/PersistentRestore 精确字段静态闭合：LevelName(外层 GameState.uc:131/137/143)、ClassName、Tag、Location、Rotation、AmmoGiveCount（武器）/AmountToAdd、StaticMesh（powerup），由 GameState.WeaponsArr/PowerupsArr 与 TravelInv 承载。
- **GUR-038**（UR-10）：具体条目已定位到源码：PlayerInvList/TakeFromPlayerList 共 88 条赋值行分布于 7 个真实源码类（不含 lint 副本），LoadoutDays 8 条（GameSinglePlayer[0..6]+AWGameSPFinal[1]），声明于 P2GameInfoSingle.uc:297 并由 GetLoadOut(:5347-5374) 消费；例：GameSinglePlayer.uc:856-867 周一 MoneyInv(20)/MapInv/CopClothesInv(bEnhancedOnly)/StatInv 与 Take NewspaperInv 等，GameSinglePlayer.uc:1042-1048 逐日装备清单。
- **GUR-039**（UR-11）：逐 URL 核对地图存在性：suburbs-3/HomeAtNight/police(Hospital)/MovieIntro/VincesHouse 均存在；AWGameSP.uc:123 StartNextDayURL="custest.fuk" 在 Maps 目录缺失。故“所有配置 URL 均解析为现有关卡”答案为否，并给出精确缺席项；AWGameSP.uc:122 StartFirstDayURL="Hospital.fuk"（Skip Intro 分支）存在。
- **GUR-040**（UR-12）：读者已穷举定位：SendPlayerTo 中 bCrossOutErrandDuringLoad 为真时调用 P2Player.DisplayMapCrossOut(ErrandCompletedDuringLoad, "", URL)（:2499-2500）；写者在 :2826-2827。
- **GUR-043**（UR-15）：Health（rebuild/Engine/Classes/Pawn.uc:124 var travel int Health）与 Armor（P2Pawn.uc:52 var (PawnAttributes) travel float）跨层携带的 ExportTravel 触发链完全坐实：SetClientTravel 写入→Viewport 字段→Tick PRE-CHECK+Section 1/2 读同一字段→条件触发→处理后清空；前版“部分闭合/断链”结论已撤回。
- **GUR-048**（UR-20）：“是否曾有任何地图加载/旅行成功”已被实测回答“是”：run5 13 锚点全链、run6 9 锚点，菜单 Start→LoadMap suburbs-3→PostTravel 进入可玩状态，并多次 ?load= 读档成功。
- **GUR-056**（UR-WP04-01）：__NFUN_129__ = UObject::execNot_PreBool（!，0x0812fd10 / slot 71）极性确定，与 PCE-WS-02 一致；CheckForErrandCompletion.uc:35 为 !IsWeekend()。
- **GUR-057**（UR-WP04-02）：DudePlayer.TravelPostAccept line 16 复合谓词静态重建并与 14-token 复核一致（114/119/129/130/132/153/154），维持已闭；P2Player 简式不得混用。
- **GUR-058**（UR-WP04-03）：LoadMap 内 BeginPlay 4 循环（4111/4111/4111/4109 次）先于 PostLoadGame_dispatch，guard 门控语义与启动期两轮 Init 路径全实测；读档 PostLoadGame_dispatch GUARD=1 后进入 PostTravel(): Loaded a saved game，相对顺序闭合。
- **GUR-060**（UR-WP04-05）：同 GUR-048：run5/run6 旅行与读档回调成功已实机观测（13/9 锚点、PostTravel 日志与可玩画面）。
- **GUR-065**（UR-WP04-10）：二者不共享枚举空间：ENetRole={ROLE_None=0, ROLE_DumbProxy=1, ROLE_SimulatedProxy=2, ROLE_AutonomousProxy=3, ROLE_Authority=4, ROLE_MAX=5}；ETravelType={TRAVEL_Absolute=0, TRAVEL_Partial=1, TRAVEL_Relative=2, TRAVEL_MAX=3}。ENetRole 2=SimulatedProxy 不等于 TravelType 2=Relative，TravelType 0=Absolute 也不等于 ROLE_None 语义。
- **GUR-066**（UR-WP04-11）：以仓库反编译产出范围为界静态闭合：T20-18 全量普查 18,968 文件中 10,847 文件含 token、80,584 次、187 distinct index 全部经 GRegisterNative 立即数映射到 308 个已注册 handler 之一（187/187，无后缀推断）；T20-12 补全 105/105 算子声明→handler 配对，T20-17 抽样核实维持。PCE-WS-02 仅界定 14-token 家族（PARTIALLY_RESOLVED），后续全量普查覆盖其残余范围。
- **GUR-068**（UR-WP04-13）：SpawnPlayActor accepted-actor 名单成员规则静态闭合：URL "N" 选项解析→哈希查找→FAcceptInfo 数组→TravelPreAccept/TravelPostAccept 派发；脚本侧 PreLevelChange（GameState.uc:1089）、PostTravel 8 类清单已对账。
- **GUR-071**（D06; TB-09）：Browse 内两路 LoadMap callsite（本地 IsLocalInternal() @0x81d387b、?load= @0x81d3d3c）与 step6 两类会话日志一一对应：新游戏旅行 Browse suburbs-3?...→LoadMap suburbs-3?... 且 guard=0；读档 Browse ...?load=20→LoadMap ..\Save\Save20.usa?...&load 且 guard=1。以日志级 per-session 分支数据闭合。
- **GUR-086**（__NFUN_* family）：以仓库反编译产出范围为界静态闭合：10,847 个含 __NFUN_* 文件、80,584 次、187 distinct index 全部直接由 GRegisterNative 立即数映射到已注册 handler（187/187，无需后缀推断）；105/105 算子配对完成。PCE-WS-02 的 14-token 有界结论被后续全量普查覆盖。

### 5.2 必须并列的口径（防止跨报告误读）

1. **GUR-061（部分进展）两段口径不等价**：权威行 issue 为 `UPendingLevel` 构造/填充与 inventory 原生转移（`OPEN_BLOCKED_BY_NATIVE`/`PRESERVED`）；PCE-WS-02 §5.8 与 Q1B 验收静态确认两处直接构造点与本地/`?load=` 两路 Pending=NULL，PCE-WS-03 `MECHANISM_PARTIAL` 给出 14 个脚本转移调用点与 GameState 载体、审查范围内无独立 native inventory-transfer helper；运行时第 6 步 §2.3 把 GUR-061 标为“跨旅行指针同一性”，实测**不保持**（`Startup.AWGameState0` 0x2304e290 → `suburbs-3.AWGameState1` 0x4ed5b900 → `Package1.AWGameState1` 0x503a6530，旧 flags 含 `RF_Destroyed`）。代码层第 4 步 §8.1 明确 `.usa` 解析**不涉及** `UPendingLevel`。不得以“指针不保持”代替“UPendingLevel/native transfer 已证或未证”。
2. **GUR-033 / GUR-034 双口径**：权威行分别问“谁调用 `SavePawnForTeleport`、相对 `Telepad.Touch` 时机”与“谁调用 `CheckToTransferPlayerInventory`、是否在 jail/travel 运行”，脚本实锤已闭合（`Telepad.uc:95-96/:101/:130/:168`；`P2GameInfoSingle.uc:4287/:4872`、`SendPlayerToJail.uc:26`，PCE-WS-03 §2/§5/§8 极性确认）；而原生第 8 步 `NATIVE_SPAWNPLAYACTOR_REPORT.md` §5.1 将 033 另记为“Travel 回调派发顺序”、034 另记为“LoadMap travel actor 接受/拒绝”，该口径须单列，不与本行混为一谈。
3. **GUR-066 / GUR-086 的边界覆盖**：PCE-WS-02 §5.10 仅完成 14-token 家族并维持 PARTIAL；后续 `NATIVE_WEAPONS_TOKEN_REPORT.md` §4.1/§7（187/187 distinct index、80,584 次、10,847 文件）、`NATIVE_OPERATOR_PAIRING_REPORT.md` §4.1（105/105 配对）在仓库反编译产出范围内完成全量覆盖，故本次判已闭合；PCE-WS-02 封存原文保持 PARTIAL 不改，运行时行为/仓外内容不在范围。
4. **GUR-025 / GUR-030 的前提更正**：GUR-025 所谓 `Touching(+0xbc)` 清理循环不存在，实为 `Projectors` 清理（PCE-WS-02 §5.4/§6），残余 `+0xd0/+0xd4` 字段身份 `NOT_VERIFIABLE` → 部分进展；GUR-030 所谓 `native super.SendPlayerEx` 在全 ELF 无符号，三处均为脚本包装（`NATIVE_TRAVEL_BRANCH_REPORT.md` §6.1），按问题实质给出真实原生链路后判已闭合。
5. **GUR-002 / GUR-013 / GUR-079 / GUR-084 的授权与前提演变**：代码层第 4 步授权只读解析 Save20/Save21 副本、运行时第 6 步真实生成与读档，使 002/013 闭合；079（“0 runtime outcomes”）与 084（“未读未创未改”的全局授权陈述）前提被推翻 → 已失效，仅“原始存档与受保护证据未改”仍成立。
6. **GUR-045 / GUR-039 / GUR-051 的诚实缺口**：`rebuild/` 中未找到 `TWPGameInfo` 类定义，weekend 行为须跨日实测（`RUNTIME_SMOKE_REPORT.md:181`）；`AWGameSP.uc:123 StartNextDayURL="custest.fuk"` 在 `game/POSTAL 2/Maps` 缺失；`ConvertToNewGameState`（`P2GameInfoSingle.uc:1820-1932`）121 个 `var travel` 字段直接复制 87 个、34 个未直接复制，“必需性”未定。

---

## 6. 仍开放清单与下一批建议

### 6.1 仍开放 9 条（按可解性排序）

**A. 须新授权（9 条，全部 `next_batch_flag=NO`，不自行开工）**

| 序 | GUR | 差什么证据/授权 | 依据 |
|---:|---|---|---|
| 1 | **GUR-064** | 预检文档仍断言 TriggersArr 被清除，而当前函数体无此操作；受保护预检文档未修改（GUR-055 已更正通用陈述）。差：明确授权更正预检文档或正式记录该断言失效。 | 06 CSV GUR-064; native/NATIVE_INVENTORY_REPORT.md §6 C3; rebuild/Postal2Game/Classes/GameState.uc:1060-1065; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md GUR-055 vs GUR-064 边界 |
| 2 | **GUR-069** | Mermaid 源文本存在但未渲染；环境有 node/npx 而无 mmdc。差：批准并部署渲染器（或在授权下确认等价渲染路径），不自行下载/安装。 | 06 CSV GUR-069; native/NATIVE_INVENTORY_REPORT.md §6 C7; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md |
| 3 | **GUR-072** | ride_23 记录 22 项中 17 项 digest 不匹配、3 locator 不可验证（2 VERIFIED/17 NOT_VERIFIED/2 LOCATOR_NOT_VERIFIABLE/1 SOURCE_MISSING）。差：授权重算/恢复原始受保护记录 digest，原件不得擅自改写。 | 06 CSV GUR-072; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md; native/NATIVE_INVENTORY_REPORT.md §6 C3 |
| 4 | **GUR-073** | PCE-WS-01 完成分类：49 个同 ID 碰撞全部 NOT_EQUIVALENT（REMAP_COMPLETE_WITH_UNRESOLVED_RELATIONSHIPS）；差：逐 claim 语义映射与授权寄存器补行/重编号。 | analysis/post_closure/semantic_claim_remapping/PCE-WS-01/PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md |
| 5 | **GUR-074** | 15 条 Phase 2 索赔无寄存器行且无替代映射；差：新增寄存器行或明确的 unmapped 处置授权。 | PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md |
| 6 | **GUR-075** | 20 个 Phase 2 ID 缺席于 55 行寄存器（15 无映射+4 partial+1 ambiguous，含 CLM-0047/0048/0058..0075）；差：授权寄存器扩展与逐条状态裁定。 | PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md |
| 7 | **GUR-076** | 矩阵与寄存器 0 exact text match，13 个跨 ID 关系（3 confirmed/9 partial/1 ambiguous）不足以重建 75 claims↔55 rows 语义对应；差：文本级语义对账授权。 | PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md |
| 8 | **GUR-078** | Phase 3.3/WP05 未授权、未产出任何工件（NOT_AUTHORIZED）。差：单独的显式范围授权；本轮不得自行开工。 | 06 CSV GUR-078; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md C6 |
| 9 | **GUR-083** | 5 个验证登记 CSV 共 28 行 schema 畸形（PHASE3_EVIDENCE_CHANGELOG.csv 11/11、CLAIM_RECONCILIATION 3 行等）；差：单独授权的 errata 修复；审计仅消费证据、未修改登记。 | analysis/post_closure/semantic_claim_remapping/PCE-WS-01/PCE_WS01_SEMANTIC_CLAIM_REMAP_REPORT.md; POST_CLOSURE_UNRESOLVED_EVIDENCE_TRIAGE.md |

> 仍开放项没有落在“代码层可解/须运行时/须编译”桶中：当前 31 条部分进展承担了所有可推进的技术工作；纯仍开放的 9 条均卡在授权、受保护文档或外部环境边界。

### 6.2 下一批建议（性价比最高，按投入产出排序；不自行开工）

1. **【最高性价比 · 代码层可解 · 一次会话内完成】GUR-001 / GUR-007 / GUR-047 合并为一条“全类序列化契约对账”**：复用 `code/CODE_USA_PARSE_REPORT.md` 的 UE1 tag 流解析器与 `code/CODE_GAMESTATE_TRAVEL_REPORT.md` 的 `CPF_Travel` 穷尽扫描，把 Save20/Save21 副本中全部 Inventory 子类 export 的属性字节与 `rebuild/` 的 `var travel` 清单逐类对账，产出规范化 CSV。一轮工作可同时把 001（全类 per-property 写入）、007（183 inventory 类覆盖）、047（完整保存契约）推向闭合，且无需新授权、不启动游戏。
2. **【代码层可解 · 低风险】GUR-051 + GUR-026 静态定稿**：GUR-051 将 87 已复制/34 未直接复制的 `var travel` 字段落 CSV 并逐项溯源（默认值/其他函数/刻意不继承）；GUR-026 把 30 条 native-lifecycle 声明逐条映射到 T20-06/T20-07 的生成/销毁指令证据。两者均为既有报告的表化延伸，不改封存证据。
3. **【须运行时 · 一次受控会话合并 8 条】在既有 xdotool+gdb 观察授权内补 3 个断点并做一次跨日/死亡/旅行清点**：`TravelPreAccept`/`TravelPostAccept` 断点（GUR-031/032/085 的完整回调顺序链）、`bChangeDayPostTravel` 与 `IncrementDay` 断点（GUR-042/063 联合触发/互斥）、跨日死亡-重生-读档与 Inventory/GameState 逐项清点（GUR-049/061/087，顺带 GUR-012/050 的 day-commit 交互）。一次会话关闭多个运行时长尾，须先由用户确认授权范围。
4. **【须运行时 · 特定场景】GUR-059 远程 ClientTravel 网络投递**：需双进程/网络测试环境；单独排期。
5. **【须编译/符号】GUR-062 guard local 精确名**：仅剩 DWARF `bLoadedSavedGame`/`MapParent` 别名 `fbreg -18628` 的定名，须符号重建才可能解决；当前按栈槽 `[ebp-0x48bc]` 引用即可，不应以业务名断言。
6. **【须新授权 · 行政/文档批】GUR-064/069/072/073-076/078/083**：按 PCE-01 与 PCE-WS-01 的既有建议打包成一份授权提案（更正受保护预检文档、批准渲染器、重算 ride_23 digest、Phase 2 语义索赔重映射/寄存器扩展、Phase 3.3/WP05 范围裁定、5 个验证 CSV schema errata），一次拍板后集中处理。

---

## 7. CSV 自检脚本与实跑输出

交付前执行 `python3 /tmp/opencode/step5_audit_build.py`（生成 89 行 CSV 并完成全部自检）：

```text
AUDIT_CLASS {'部分进展': 31, '已闭合': 34, '已失效': 15, '仍开放': 9} 89
SOLVABILITY {'代码层可解': 6, '已闭合': 34, '须运行时': 24, '已失效': 15, '须编译': 1, '须新授权': 9}
NEXT_BATCH {'YES': 14, 'NO': 75}
F_CLASS {'F2': 18, 'F6': 5, 'F4': 26, 'F1': 13, 'F3': 7, 'F5': 20} RUNTIME {'NO': 72, 'YES': 15, 'PARTIAL': 2} AUTH {'NO': 84, 'YES': 5}
CSV_OK 89 rows 11 cols BOM=no CR=no
SHA256 3949ac72cefa1f61ae99cf68fcc87895d5136f97cc1121f8abea92d37f7dd0a0
```

自检断言覆盖：UTF-8 无 BOM、无 CR、表头 11 列且每行字段数=表头、89 数据行且 GUR-001..089 严格递增、四类计数和=89、F1–F6/runtime_required/authorization_limited 与 conformance 卡片逐项一致、59 条 WP UR↔GUR 映射逐行一致；逗号字段均由 `csv.DictWriter` 自动加引号并保持原始文本 round-trip。

---

## 8. 交付与授权说明

- 新增文件仅两份：`code/CODE_UNRESOLVED_AUDIT_REPORT.md`、`code/CODE_UNRESOLVED_AUDIT_89.csv`；提交推 `rebuild/stp-ucc-trial`，提交信息注明第 5 步建议口径与只读边界。
- 权威 GUR 登记表与所有封存证据零改动；本报告/CSV 的任何“已闭合/已失效”仅为清账建议，是否回写权威登记及是否启动下一批工作均待用户拍板。

**报告结束。**
