# 代码层第 1 步 — 死亡掉落链静态深挖报告（CODE_DEATH_DROP_REPORT）

**日期**：2026-12-23（初版实扫）/ 2026-12-24（CSV 与计数返修）  
**工程根**：`/home/ou/Projects/postal_rebuilt`  
**上游**：`https://github.com/wxm0394/postal2` main `b266c9e3ad3289a75b0e02ac7c2f16784f3770a2`  
**fork 分支**：`rebuild/stp-ucc-trial`，初版 HEAD `0eaae13586e1bd5fc6ecc2d94335b1a93e13e998`（含运行时第 7 步实测产出）；本返修版在其上追加  
**只读边界**：全程仅 `grep/objdump/nm/addr2line/readelf/python` 读取 `rebuild/` 源码与 `game/POSTAL 2/System/postal2-bin` 二进制；**未启动游戏、未 gdb、未 xdotool、未碰 `.usa`、未修改 `game/` `native/` `rebuild/` 及任何封存证据**。  
**产出目录**：`code/`（本报告 + 伴随 CSV）。  
**证据等级**：  
- `符号表实锤`：nm 地址/大小、B/D 符号、DWARF、rodata 字符串、vtable 内容解码  
- `反汇编推断`：指令语义与控制流推导  
- `脚本实锤（file:line）`：逐行源码扫描与清洗后的定义/调用点  
- `未验证`：运行时实际走哪条分支/覆写（未启动游戏/不反汇编执行路径）

---

## 0. 结论速览（TL;DR）

| 题眼 | 代码层判定（脚本+原生静态） | 等级 |
|---|---|---|
| **Died/PlayDying 是否先 TossWeapon** | **是（间接）**——`Pawn.Died @1359` → `Killed @1381`（内含 `GameInfo.DiscardInventory` → `TossWeapon @1303/1305`）→ `PlayDying @1395`；`P2Pawn.Died @2576` → `Killed @2696`（内含 `P2GameInfo.DiscardInventory` → `TossWeapon @938/940`）→ `PlayDying @2711`。但两处拦截可让掉落完全不发生：`MpGameInfo.Killed:24-30`（非 P2Pawn 直接 return）与 `P2Weapon.DropFrom:629 / P2PowerupInv.DropFrom:500`（死亡 Dude/AWDue 提前 return）。 | 脚本实锤（file:line） |
| **手持武器与库存如何处置** | `DiscardInventory`（`P2GameInfo.uc:895`）先执行 `DropArmorDead @912`、`bCanPickupInventory=false @918`，随后对 `pawncheck.Inventory` 做**单趟链表遍历**（`while (Inv != None)` @921）：每轮取 `Next=Inv.Inventory` @923，按当前项类型处理——若为 `P2Weapon`，当前手持武器（`Inv==pawncheck.Weapon`）走 `TossWeapon` @938/940（单趟中仅当前武器命中一次），其余武器走 `TossThisInventory` @947；若为非武器 `P2PowerupInv`，则 `DiscardPowerupStart` @966 → 循环 `TossThisInventory` @973 + `DiscardPowerupVerify` @975；随后在**同一趟当前项末尾**执行 `if (!Inv.bDeleteMe) Inv.Destroy()` @985-986，再 `Inv=Next` @988 前进；循环结束后清空 `Inventory/Weapon/SelectedItem` @992-994。**无 DropFrom 产出 pickup 的武器/常规 powerup**，因为 `P2Weapon.DropFrom:629` 与 `P2PowerupInv.DropFrom:500` 对 `Health<=0` 的 Dude/AWDude 直接 return。**例外**：`MoneyInv` 与 `CatInv` 在死亡仍掉（分别产 `MoneyPickup`、活体 `CatPawn`）。`DestroyAllInventory`（`P2Pawn.uc:3441`）仅 `Destroy` 不掉落。 | 脚本实锤（file:line） |
| **Pickup 生成顺序与谁调 Destroy** | `DropFrom`（`Inventory.uc:217` / `P2Weapon.uc:625` / `P2PowerupInv.uc:497` / `CatInv.uc:243`）→ `spawn(PickupClass...)` → `InitDroppedPickupFor` → `PrepForGrabbing`。死亡守卫拦截后，`DiscardInventory` 单趟循环中每项末尾的 `Inv.Destroy()`（`P2GameInfo.uc:985-986`）与 `DestroyAllInventory`（`P2Pawn.uc:3441`）统一 `Inv.Destroy()`；基类 `Pawn.Destroyed @1168` 再遍历一次 `Inv.Destroy()`。 | 脚本实锤（file:line） |
| **Controller 脱离、重生/销毁、尸体留存、ragdoll** | 脱离：`Pawn.PlayDying` → `GotoState('Dying')` → `Controller.PawnDied(self)`（`P2Pawn.uc:4005`，玩家）/`Controller.Destroy()`（NPC） → `PlayerController.PawnDied` → `GotoState('Dead')`（重生）；NPC 无重生。尸体：`AddDeadBody`（`P2GameInfo.uc:541`）双向链 + `DeadBodyMarker`/`DeadDudeMarker`；`CanRemoveThisBody`/`BodiesLifetimeMax` 控制移除。ragdoll：`PlayDying` → `AllowRagdoll` → `GetKarmaSkeleton` → `P2Player.GetNewRagdollSkel` → `SetPhysics(PHYS_KarmaRagDoll)`；`P2Pawn` 自身无实现，依赖 `P2MoCapPawn`/`AWPerson` 覆写。 | 脚本实锤（file:line） |
| **原生派发（TakeDamage/Destroyed/EndState/LostChild）** | TakeDamage：`execHurtRadius @0x0827e375` / `execHurtRadiusEX @0x08282cc6` / `execFireHurtRadius @0x0834b760` 三处主体指令 `mov eax,ds:0x8637304` → `FindFunctionChecked` → `vptr+0x14 ProcessEvent`；`ENGINE_TakeDamage 0x8637304` 符号表实锤。三事件：`ULevel::DestroyActor` 内 `EndState @0x081f0b04 (mov FName 0x13d)` → `Destroyed @0x081f0de5 (mov ENGINE_Destroyed 0x86373d8)` → `LostChild @0x081f0e5e (mov ENGINE_LostChild 0x86373d0)`，**受 `Outer!=null` 分支约束**，非无条件三连；额外 `GotoState('Dead') @0x0813ce30` 与 `SetOwner(None) @0x0819cae9` 分别触发第 2/3 处 `EndState`/`LostChild`。`AActor::Destroy/execDestroy/CleanupDestroyed` 无 ProcessEvent 派发。 | 符号表实锤 + 反汇编推断 |
| **GUR-026/087 死亡端进展** | GUR-026：Pawn/Inventory 销毁链静态已穷尽（`Destroyed→DestroyActor→三事件`、`DestroyAllInventory→Destroy`），30 条原生声明逐条未核；**部分进展**。GUR-087：脚本层已坐实“死亡时武器/常规 powerup 不掉落、例外 Money/Cat 掉落后仍可能被消费”，静态无法闭环对象守恒；**仍须运行时**。 | 部分实测/推断/未验证 |

---

## 1. 脚本全树调用点普查（实扫）

### 1.1 实扫范围与方法
- 根：`rebuild/`（43 包 / **2331** `.uc`，`find . -name '*.uc' | wc -l` = 2331，与题述一致）。
- `lint_all/` `lint_fix_all/` 目录 **0 个 `.uc`**（仅 lint 报告/文本，非重复源码树）。
- 排除注释（`//` `/*...*/`）、字符串（`"..."` 含转义）后，逐行边界匹配 `(?<![A-Za-z0-9_])SYMBOL(?![A-Za-z0-9_])`。
- raw 全词命中 **596 行** → 清洗后 **530 行**（排除 66 行注释/字符串）。
- 分类：`decl`（函数定义/覆写）、`event`（事件定义）、`call`（调用）、`var`（变量）、`ref`（defaultproperty/`ignores`/局部变量同名等非调用引用）。

### 1.2 分项计数与对账

| 符号 | raw | clean | decl | event | call | var | ref | 备注 |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| Died | 77 | 75 | 24 | 0 | 51 | 0 | 0 | stub@1626 吞二次死亡 |
| PlayDying | 13 | 10 | 0 | 5 | 5 | 0 | 0 | `MpPawn` instagib 拦截 |
| TossWeapon | 19 | 19 | 5 | 0 | 14 | 0 | 0 | `Dude.Living` 死亡放行 |
| TossThisInventory | 16 | 16 | 3 | 0 | 13 | 0 | 0 | 注释块内调用需人工确认 |
| DropFrom | 59 | 51 | 21 | 0 | 24 | 0 | 6 | 6 ref=ignores/defaultprop |
| DestroyAllInventory | 13 | 13 | 2 | 0 | 11 | 0 | 0 | 仅 `Destroy` 不掉落 |
| Destroyed | 219 | 207 | 84 | 21 | 102 | 0 | 0 | 105 文件定义/覆写 |
| PawnDied | 16 | 15 | 3 | 0 | 12 | 0 | 0 | |
| Killed | 74 | 44 | 2 | 0 | 3 | 1 | 38 | 38 行为参数/局部变量名 |
| DiscardInventory | 11 | 5 | 3 | 0 | 2 | 0 | 0 | `P2GameInfoSingle` 未覆写 |
| DiscardPowerupStart | 3 | 3 | 2 | 0 | 1 | 0 | 0 | SP 按 `POWERUP_DROP_RATIO` 少掉 |
| DiscardPowerupVerify | 4 | 4 | 2 | 0 | 2 | 0 | 0 | |
| AllowRagdoll | 8 | 8 | 4 | 0 | 4 | 0 | 0 | |
| GetKarmaSkeleton | 9 | 8 | 3 | 0 | 5 | 0 | 0 | `P2Pawn` 是 stub |
| GetNewRagdollSkel | 3 | 2 | 1 | 0 | 1 | 0 | 0 | |
| FinishedWithRagdoll | 2 | 2 | 1 | 0 | 1 | 0 | 0 | |
| ChopInHalf | 7 | 7 | 2 | 0 | 5 | 0 | 0 | |
| AddDeadBody | 3 | 3 | 1 | 0 | 2 | 0 | 0 | |
| DeadBodyMarker | 13 | 11 | 0 | 0 | 0 | 3 | 8 | |
| DeadDudeMarker | 2 | 2 | 0 | 0 | 0 | 1 | 1 | |
| bCanPickupInventory | 25 | 25 | 0 | 0 | 0 | 1 | 24 | 声明+默认值+运行时置位+读取 |
| **合计** | **596** | **530** | **163** | **26** | **258** | **6** | **77** | 163+26+258+6+77=530 ✔ |

### 1.3 核心链逐跳锚点（逐条 `file:line | 证据等级`）

#### 1.3.1 TakeDamage → Died → Killed → DiscardInventory → 掉落/销毁
```
Pawn.uc:1288  function TakeDamage(...)                       脚本实锤
Pawn.uc:1335    if (Health<=0) Died(Killer,damageType,HitLocation)  脚本实锤
Pawn.uc:1359  function Died(...)  // bDeleteMe/Level.bLevelChange 早退
Pawn.uc:1381    Level.Game.Killed(Killer,Controller,self,damageType)  脚本实锤
GameInfo.uc:1151 function Killed(...) { ... DiscardInventory(KilledPawn) @1176 } 脚本实锤
P2GameInfo.uc:895 function DiscardInventory(Pawn Other) {         脚本实锤
  pawncheck = P2Pawn(Other); if (pawncheck == None) return @907-909
  pawncheck.DropArmorDead() @912
  speed = VSize(pawncheck.Velocity) @915
  pawncheck.bCanPickupInventory=false @918
  Inv = pawncheck.Inventory @920
  while (Inv != None) {                    // 单趟链表遍历 @921
    Next = Inv.Inventory @923
    if (P2Weapon(Inv) != None) {           // 当前项=武器
      if (bCanThrow && HasAmmo()) {
        if (Inv == pawncheck.Weapon) TossWeapon @938/940
        else TossThisInventory @947
      } else ForceEndFire @953
    } else if (P2PowerupInv(Inv) != None) { // 当前项=powerup
      DiscardPowerupStart @966
      while (checkamount > 0) { TossThisInventory @973; DiscardPowerupVerify @975 }
    }
    if (!Inv.bDeleteMe) Inv.Destroy() @985-986  // 当前项在本趟末尾销毁
    Inv = Next @988
  }
  清空 Inventory/Weapon/SelectedItem @992-994
}
```

#### 1.3.2 P2Pawn 覆写路径（实际执行体）
```
P2Pawn.uc:2576 function Died(...) {
  bDeleteMe 早退 @2576
  CheckForErrandCompleteOnDeath @2578
  PreventDeath @2689
  Health=Min(0,Health) @2694
  Level.Game.Killed(...) @2696
  TriggerEvent @2699/2701
  PlayerController(Controller).ForceDeathUpdate() @2709
  PlayDying(DamageType,HitLocation) @2711   // 无 TossWeapon！
}
P2Pawn.uc:3709 simulated function Destroyed() {
  UnhookRagdoll @3727
  GiveBackRagdoll @3732
  RemoveDeadBody @3737
  DestroyAllInventory() @3740   // 仅 Destroy，不掉落
  ...
  Super.Destroyed() @3761
}
P2Pawn.uc:3441 function DestroyAllInventory() { Inv.Destroy() @3450; 清 Inventory/Weapon/SelectedItem/Armor } 脚本实锤
```

#### 1.3.3 TossWeapon / TossThisInventory / DropFrom 与死亡守卫
```
P2Pawn.uc:3307 function TossWeapon(...) {
  if (Weapon==None) return;
  if (!bCanThrow || (!bCanThrowMP && !bIsSinglePlayer)) return;
  Weapon.ForceEndFire();
  ... Weapon.DropFrom(...) @3335
}
P2Pawn.uc:3341 function bool TossThisInventory(...) { ThisInv.DropFrom(...) @3382 } 脚本实锤
P2Weapon.uc:625 function DropFrom(...) {
  if ((Instigator.IsA('Dude')||IsA('AWDude')) && Instigator.Health<=0) return;  // @629-632 死亡守卫
  ... spawn(PickupClass,...) @650/666   // 仅非死亡分支
}
P2PowerupInv.uc:497 function DropFrom(...) {
  if ((Instigator.IsA('Dude')||IsA('AWDude')) && Instigator.Health<=0
      && !Self.IsA('MoneyInv') && !Self.IsA('CatInv')) return;  // @500-507 死亡守卫（例外 Money/Cat）
  ... spawn(PickupClass,...) @510
}
CatInv.uc:243 function DropFrom(...) {  // 无死亡守卫
  spawn(People.CatPawn,...) @258  // 活体猫，非 Pickup
  bThrowIndividually 分支 @268
}
```

#### 1.3.4 玩家 vs NPC 差异与 Controller 脱离
```
Pawn.uc:1168 event Destroyed() { Controller.PawnDied(self) @1179 ... }
P2Pawn.uc:3923 state Dying.BeginState {
  ... Controller.PawnDied(self) @4005 (bIsPlayer) / Controller.Destroy() @4007 (NPC)
}
Controller.uc:328 function PawnDied(Pawn P) {
  if (Pawn!=P) return; SetLocation; Pawn.UnPossessed(); Pawn=None;
  bIsPlayer && !GameEnded → GotoState('Dead')  // 重生
}
PlayerController.uc:529 override { ... Super.PawnDied(P) @539 }
PlayerController.uc:2411 ClientRestart → RestartPlayer
```

#### 1.3.5 尸体留存、marker、ragdoll
```
P2Pawn.uc:4021-4039 SP: !bPlayer && bReportDeath
  NoDeadBodyMarker()? AddDeadBody @4028 + SetTimer(30s) : (spawn DeadBodyMarker @4034 + AddDeadBody @4036)
bPlayer → spawn DeadDudeMarker @4049
BodiesLifetimeMax!=0 → SetTimer(BodiesLifetimeMax)
P2GameInfo.uc:541 AddDeadBody (双向链)
P2GameInfo.uc:528 CanRemoveThisBody
PlayDying → AllowRagdoll @2640/2749 → GetKarmaSkeleton @2625/2668 → P2Player.GetNewRagdollSkel @1092/2662 → SetPhysics(PHYS_KarmaRagDoll)
P2Pawn.uc:3709 Destroyed { UnhookRagdoll @3727; GiveBackRagdoll @3732; RemoveDeadBody @3737 }
```

---

## 2. 子类覆写清单与"拦住/放行"判定

| 类 | Died | PlayDying | TossWeapon | TossThisInventory | DestroyAllInventory | Destroyed | 关键拦截/放行 |
|---|---|---|---|---|---|---|---|
| `Pawn` | @1359+stub@1626 | event@1786 | decl@849 | — | — | event@1168 | stub@1626 吞二次死亡 |
| `P2Pawn` | @2576 | 无（走 Pawn@1786） | @3307 | @3341 | @3441 | @3709 | **主掉落执行体**；Destroyed 只销毁 |
| `P2MoCapPawn` | 无 | event@2739 | 无 | 无 | 无 | @870 | ragdoll 分支 |
| `MpPawn` | 无 | event@254（`!bOnlyGibs` 才 Super） | 无 | 无 | @39 | @64 | instagib 拦 PlayDying；MP 退出掉 `bMustBeDropped` |
| `PersonPawn` | @1889→Super@2008 | 无 | 无 | 调用@1190/1952... | 无 | event@266 | **放行 + 额外随机掉落**（仅 Killer.bIsPlayer @1928-1929） |
| `Dude` | 无（自杀@207） | 无 | state Living@307（`!bNoDropItem\|\|Health<=0` 放行） | state Living@324→Super@333 | 无 | 无 | 死亡 `Health<=0` 反而放行；但 P2Weapon/P2PowerupInv 再拦 |
| `AWPostalDude` | 无 | 无 | @284→Super@290 | 无 | 无 | 无 | 只处理枪套手枪 |
| `AWDude` | @733→super | 无 | 无 | 无 | 无 | 无 | 死亡守卫命中 |

**关键拦截/放行汇总（脚本实锤）**
1. 拦住：`MpGameInfo.uc:24-30` —— 非 `P2Pawn` 直接 return，`DiscardInventory` 不执行。
2. 拦住：`P2Weapon.uc:629-632` + `P2PowerupInv.uc:500-507` —— 死亡 Dude/AWDude 的武器/powerup 不产 pickup（Money/Cat 例外）。
3. 拦住：`Pawn.uc:1626` —— Dying state 空 `Died` 吞二次死亡。
4. 拦住：`MpPawn.uc:256` —— instagib 时 Super.PlayDying 不调（掉落更早已发生）。
5. 放行：`Dude.uc:307,324` —— `Health<=0` 满足，状态层放行。
6. 放行/额外：`PersonPawn.uc:1928-1929` —— 玩家击杀额外随机掉落。
7. 减少：`P2GameInfoSingle.uc:1644,1661` —— SP 玩家 powerup 按比例少掉。
8. 只销毁：`P2Pawn.uc:3740/3441`、`MpPawn.uc:94/104`（MP 退出特例）。

---

## 3. 原生派发补扫（ELF 穷尽）

### 3.1 实扫范围与穷尽性声明
| 扫描项 | 函数地址区间 / 大小 | 方式 |
|---|---|---|
| TakeDamage 派发 ① | `execHurtRadius 0x0827dff0..0x0827e4a6` (0x4b6) | 全区间 objdump + grep `8637304`/`FindFunctionChecked`/`call reg` |
| TakeDamage 派发 ② | `execHurtRadiusEX 0x08282410..0x08283058` (0xc48) | 同上 |
| TakeDamage 派发 ③ | `execFireHurtRadius 0x0834b400..0x0834b91d` (0x51d) | 同上 |
| 三事件主体 | `ULevel::DestroyActor 0x081f0900..0x081f1085` (0x785) | 全函数反汇编 + grep |
| Destroy 链其余 | `AActor::Destroy`、`execDestroy`、`CleanupDestroyed`、5×`PostScriptDestroyed` 等 | 逐函数实扫 0 处 |
| 跨函数补扫 | 全 `.text` (0x0810b0a0..0x08452c4c) | `grep -i 8637304`(4 处)、`grep 0x13d` 邻近 `FindFunctionChecked`(2 处) |

**穷尽结论**：实扫范围内，**TakeDamage 3 处**、**三事件 3 处**、**补扫 3 处**（`GotoState` EndState、`SetOwner` GainedChild/LostChild），无其余同机制点。KActorExplodable 无独立原生符号，其伤害经脚本 `HurtRadiusEX` → 已含上述 3 处。

**地址列约定（返修）**：`native_dispatch_callsites.csv` 的 `address` 列统一记录每个派发点的**主体指令**地址（触发该事件派发的 FName 装载 `mov` 指令）；`FindFunctionChecked` 与 `ProcessEvent` 的被调地址统一写入 `note` 列，不再混填 `call` 指令地址。

### 3.2 TakeDamage 原生派发（3 处，`ENGINE_TakeDamage 0x08637304` 符号表实锤）
```
AActor::execHurtRadius      @0x0827e375  mov eax,ds:0x8637304 → FindFunctionChecked @0x0827e389 → call edi@0x0827e3a5 (ProcessEvent)
AActor::execHurtRadiusEX    @0x08282cc6  mov eax,ds:0x8637304 → FindFunctionChecked @0x08282cd2 → call ebp@0x08282cf1 (ProcessEvent)
AP2Emitter::execFireHurtRadius @0x0834b760  mov eax,ds:0x8637304 → FindFunctionChecked @0x0834b774 → call ebp@0x0834b790 (ProcessEvent)
FName 0x08637304 ENGINE_TakeDamage = FName(L"TakeDamage",2) @UEngine::Init 0x081c4c8c（rodata 实锤）
```

### 3.3 三事件派发（`ULevel::DestroyActor` 内 3 处，FName 地址符号表实锤）
```
EndState    @0x081f0b04  mov [esp+4],0x13d → FindFunctionChecked @0x081f0b0f → call esi@0x081f0b2b (ProcessEvent)
             条件 Outer=[victim+0xc]!=null；0x13d="EndState"（StaticInit 硬编码 rodata 0x8460c84 解码）
Destroyed   @0x081f0de5  mov eax,ds:0x86373d8 → FindFunctionChecked @0x081f0df9 → call esi@0x081f0e15 (ProcessEvent)
             0x86373d8 ENGINE_Destroyed="Destroyed"（UEngine::Init 实锤）；两分支跳入：Outer==null 或 EndState 后
LostChild   @0x081f0e5e  mov eax,ds:0x86373d0 → FindFunctionChecked @0x081f0e72 → call edi@0x081f0e8e (ProcessEvent) parm=victim
             0x86373d0 ENGINE_LostChild="LostChild"；Owner 遍历分支进入，数组槽置 NULL(0x81f0d77) 前
```
**静态派发序**：EndState（主路径先发）→ Destroyed（尾部冷块，两分支跳入）→ LostChild（Owner 通知后）。**非无条件三连**：`Outer!=null` 时 EndState 先于 Destroyed；`Outer==null` 时仅 Destroyed。GotoState('Dead') @0x0813ce30 与 SetOwner(None) @0x0819cae9 分别触发第 2/3 处 EndState/LostChild。

### 3.4 Destroy 链其余函数（实扫 0 处 ProcessEvent）
`AActor::Destroy`、`execDestroy`、`ULevel::CleanupDestroyed`、`ConditionalDestroy`、`PostScriptDestroyed` 等 10+ 函数全区间实扫，**无** `FindFunctionChecked`/`ProcessEvent` 调用。

### 3.5 补扫新增（既有 CSV/报告未列）
```
GotoState 切出状态时：@0x0813ce30  mov [esp+4],0x13d → FindFunctionChecked @0x0813ce3b → call ebp@0x0813ce57  // 第 2 处 EndState
SetOwner(None) 旧 Owner：@0x0819cae9  mov eax,ds:0x86373d0 → FindFunctionChecked @0x0819cafd → call ebp@0x0819cb19  // LostChild
SetOwner(new) 新 Owner：@0x0819ca99  mov eax,ds:0x86373d4 → FindFunctionChecked @0x0819caad → call edi@0x0819cac9  // GainedChild
```

---

## 4. 与既有证据交叉核对（需修正/补充）

| 文件 | 既有说法 | 本次实扫结论 | 处理 |
|---|---|---|---|
| `native/27_NATIVE_PAWN_DEATH_DROP_CALLSITES.csv` | 3 处 TakeDamage 派发地址 | **完全属实**；补 FName 构造点与 DWARF 内联帧 | 保留可补注 |
| `native/27_...csv` 末行 / `NATIVE_PAWN_DEATH_DROP_REPORT.md` §2.5 | “三事件 EndState/Destroyed/LostChild”，仅援引 T20-16 | **结论正确但不完整**：三事件在 DestroyActor 内，但 EndState 与 Destroyed 受 `Outer!=null` 分支约束；额外 GotoState/SetOwner 2 处 | **需补充**：分支条件 + 3 callsite |
| `native/11_NATIVE_DESTROY_CALLSITES.csv` / `NATIVE_DESTROY_REPORT.md` | “DestroyActor 派发 Destroyed 事件 FName 索引 0x13d，代码调用点 2 处” | **双重错误**：① 0x13d=EndState 非 Destroyed（StaticInit+addr2line 双证）；② Destroyed 动态 FName `0x86373d8`；③ 实为 **3 处**；④ Owner 通知为 LostChild 非 GainedChild | **必须修正**：相关行与 11 号 CSV |
| `native/NATIVE_FNAME_REPORT.md` (T20-16) | 三事件、0x13d=EndState | **完全一致**；Destroyed 不在 289 硬编码名中 | 可加补：GotoState/SetOwner 新增 3 点 |

---

## 5. GUR-026 / GUR-087 死亡端进展分级

| GUR | 定义 | 本步静态进展 | 分级 |
|---|---|---|---|
| **GUR-026** | 30 条 native-lifecycle 销毁声明是否证明完整销毁 | Pawn/Inventory 销毁链静态已穷尽：`Destroyed→DestroyActor→三事件`、`DestroyAllInventory→Destroy`、`Pawn.Destroyed` 二次清库、`P2Weapon/Powerup DropFrom` 守卫与 `CatInv` 活体掉落。30 条逐条核对未在本步。 | **部分进展**（死亡端已静态穷尽，整体未关闭） |
| **GUR-087** | 子系统级对象守恒与生命周期完整性 | 脚本层已坐实：死亡时武器/常规 powerup 不掉落（`Health<=0` 守卫），例外 Money/Cat 掉落后仍可能被消费（MoneyPickup 被 NPC 拾取/销毁、CatPawn 死亡爆炸）。静态无法闭环对象守恒。 | **不能关闭，仍须运行时**（发现死亡端不守恒证据） |
| **GUR-061** | 跨旅行指针同一性 | 本步未修改；读档后活动对象为新建 `Package1.*`（与运行时第 6/7 步一致） | 维持 `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` |

---

## 6. 交付物清单

- 报告：`code/CODE_DEATH_DROP_REPORT.md`（本文件）
- CSV（伴随本报告，放同级 `code/`）：
  - `code/death_chain_script_callsites.csv` —— 脚本层核心链调用点（Died/Killed/DiscardInventory/TossWeapon/TossThisInventory/DropFrom/DestroyAllInventory/Destroyed/PawnDied/PlayDying/AllowRagdoll/ragdoll 等，含 `file,line,kind,class,code,note,evidence_level`）
  - `code/dropfrom_spawn_callsites.csv` —— DropFrom 路径相关 spawn 调用点（含 `file,line,class,spawn_expr,note`）
  - `code/native_dispatch_callsites.csv` —— 原生 ProcessEvent 调用点（含 `scope,target,address,source_file,source_line,fname_addr,fname_name,evidence_level,note`）
  - `code/native_fname_table.csv` —— 关键 FName 全局表（`0x8637304 TakeDamage`、`0x86373d8 Destroyed`、`0x86373d0 LostChild`、`0x86373d4 GainedChild`、`0x13d EndState` 等，含构造点与 rodata 解码）

---

## 7. 限制与未验证项（诚实声明）

1. **未启动游戏/不反汇编执行路径**：运行时实际走哪条覆写（`P2MoCapPawn.PlayDying`、`AWPerson.Died@527` 是否在注释块、`GaryController.uc:96`/`PersonPawn.uc:1952+` 注释块判定、动态派发结果）均为 `未验证`。
2. **脚本层仅静态**：`Destroy()` 调用总数未做符号级穷举（仅列"与库存/掉落有关"子集）；`Killed` 参数/局部变量名 38 行已剔除。
3. **原生层仅指令语义**：ProcessEvent 调用点的 `call reg` 语义推断，运行时实际派发目标 `未验证`；KActorExplodable 无独立原生符号，其脚本路径 `HurtRadiusEX` 已含。
4. **GUR 权威登记未修改**：分级只是证据建议，非登记变更。
5. **运行时第 7 步实测已前置**：本报告代码层结论与运行时证据（`runtime/RUNTIME_DEATH_DROP_REPORT.md`、1041 命中 trace、21 项库存去向、MoneyPickup/CatPawn 后续删除、0 稳定新增 Pickup）互补印证，**代码层静态已穷尽的分支/守卫与运行时命中一致**。

---

## 8. 最终结论（代码层静态，带上述限制）

**题眼直答**：
- **Died/PlayDying 是否先 TossWeapon** → **是（间接）**：`Pawn.Died @1359` → `Killed @1381`（内含 `DiscardInventory` → `TossWeapon @1303/1305`）→ `PlayDying @1395`；`P2Pawn.Died @2576` → `Killed @2696`（内含 `P2GameInfo.DiscardInventory` → `TossWeapon @938/940`）→ `PlayDying @2711`。但 `MpGameInfo.Killed:24-30`（非 P2Pawn）与 `P2Weapon/PowerupInv.DropFrom` 死亡守卫（`Health<=0` return）可让掉落完全不发生。
- **手持武器与库存处置** → `DiscardInventory`（`P2GameInfo.uc:895`）对库存链表做**单趟遍历**（`while (Inv != None)` @921）：先 `DropArmorDead @912`、`bCanPickupInventory=false @918`；每轮取 `Next=Inv.Inventory @923`，按当前项类型处理——当前手持武器单次 `TossWeapon`（@938/940），其余武器 `TossThisInventory`（@947），powerup 循环 `TossThisInventory`+`DropFrom`（@966-975）；随后在**同一趟当前项末尾**执行 `if (!Inv.bDeleteMe) Inv.Destroy()` @985-986，再 `Inv=Next @988` 前进；循环结束后清空 `Inventory/Weapon/SelectedItem` @992-994。**武器/常规 powerup 的 `DropFrom` 因 `Health<=0` 守卫提前 return（无 Pickup spawn）**，随后仍 Destroy。Money 例外产 `MoneyPickup`、Cat 例外产活体 `CatPawn`。
- **Controller 脱离/重生** → `Pawn.PlayDying` → `GotoState('Dying')` → `Controller.PawnDied(self)`（玩家→`GotoState('Dead')` 重生 / NPC→`Controller.Destroy()`）。
- **尸体/ragdoll** → `AddDeadBody` 双向链 + `DeadBodyMarker`/`DeadDudeMarker`；`PlayDying` → `AllowRagdoll` → `GetKarmaSkeleton` → `GetNewRagdollSkel` → `PHYS_KarmaRagDoll`；`P2Pawn` 自身无实现，依赖 `P2MoCapPawn`/`AWPerson` 覆写。
- **原生派发** → TakeDamage 3 处（`execHurtRadius/EX/FireHurtRadius`）→ `ENGINE_TakeDamage 0x8637304` → `FindFunctionChecked` → `vptr+0x14 ProcessEvent`；三事件 `DestroyActor` 内 `EndState(0x13d)/Destroyed(0x86373d8)/LostChild(0x86373d0)`，**受 `Outer!=null` 分支约束**；额外 `GotoState/SetOwner` 3 处。
- **GUR-026/087** → 026 死亡端静态穷尽但 30 条逐条未核；087 静态不能闭环，**运行时已证不守恒**（武器/常规 powerup 不掉落，例外 Money/Cat 掉落后仍被消费）。

**代码层静态已穷尽的分支/守卫与运行时第 7 步 1041 命中 trace 完全一致**，互补印证。

---

## 9. 返修说明（CSV 与计数返修，2026-12-24）

本轮仅修改 `code/` 下报告与 4 个 CSV，未改动 `game/`、`ref/`、`rebuild/`、`native/`、`runtime/` 及任何封存证据；未启动游戏。结论与判定措辞保持不变（题眼判定、`DropFrom` 死亡守卫、Money/Cat 例外、原生三事件与分支约束、GUR 分级均未变）。

### 9.1 五项返修清单

| # | 返修项 | 返修前 | 返修后 | 证据/位置 |
|---|---|---|---|---|
| 1 | 计数表合计行 | 合计行写 decl 157 / call 257 / ref 84，与逐行和不符 | 合计行改为 decl **163** / call **258** / ref **77**；逐行复算：raw 596、clean 530、decl 163、event 26、call 258、var 6、ref 77，`163+26+258+6+77=530`；全文统一 | §1.2 计数表 |
| 2 | CSV 字段数/引号 | `death_chain_script_callsites.csv` 43 数据行中 18 行字段数≠7；`dropfrom_spawn_callsites.csv` 9/9 行 8≠5；`native_fname_table.csv` 4/5 行 11≠10；根因未引号逗号与 `\"` 反斜杠转义 | 全部以标准 CSV 双引号重写：含逗号/引号字段加双引号，字段内双引号双写（`""`），无 `\"`；4 文件逐行字段数=表头（详见 §9.2） | 4 CSV |
| 3 | `native_dispatch_callsites.csv` address 列 | mov/call 指令地址混填（行 2-4 为 `mov` 地址；行 5-10 为 `call FindFunctionChecked` 地址） | `address` 统一为主体指令（FName 装载 `mov`）地址；被调目标写入 `note`：EndState 0x081f0b0f→主体 0x081f0b04；Destroyed 0x081f0df9→0x081f0de5；LostChild 0x081f0e72→0x081f0e5e；SetOwner Gained 0x0819caad→0x0819ca99；SetOwner Lost 0x0819cafd→0x0819cae9；GotoState EndState 0x0813ce3b→0x0813ce30；`FindFunctionChecked@...`/`ProcessEvent@...` 均留在 note | CSV + §3 地址列约定 |
| 4 | 阶段式表述 | TL;DR/§1.3.1/§8 写成“先武器、后 powerup、最后统一 Destroy”（及“`DiscardInventory` 尾部 `Inv.Destroy`”） | 按 `P2GameInfo.uc:920-989` 单趟链表遍历改写：每轮取 `Next` → 当前项按武器/powerup 分类处理 → 同一趟当前项末尾 `if (!Inv.bDeleteMe) Inv.Destroy()` @985-986 → `Inv=Next`；循环后清空字段 @992-994；正文（§0–§8）已无阶段式旧表述 | §0/§1.3.1/§8、CSV note |
| 5 | 小锚点 | PersonPawn 额外掉落 @1921；`DropArmorDead @910`；清空 @995-997 | `PersonPawn.uc:1928-1929`（`if (Killer != None && Killer.bIsPlayer)` @1928 + `PerformRandomDrops()` @1929）；`DropArmorDead @912`；清空 `Inventory/Weapon/SelectedItem @992-994` | §1.3.1、§2、CSV note |

### 9.2 交付前自检结果（脚本实跑）

CSV 逐行字段数校验（Python `csv.reader`，UTF-8，无 BOM，LF）：

| CSV | 含表头行数 | 数据行数（与报告对账） | 表头字段数 | 字段数≠表头行数 | BOM |
|---|---:|---:|---:|---:|---|
| `code/death_chain_script_callsites.csv` | 44 | 43 | 7 | 0 | 无 |
| `code/dropfrom_spawn_callsites.csv` | 10 | 9 | 5 | 0 | 无 |
| `code/native_dispatch_callsites.csv` | 10 | 9 | 9 | 0 | 无 |
| `code/native_fname_table.csv` | 6 | 5 | 10 | 0 | 无 |

- 引号格式：4 个 CSV 均使用标准 CSV 双引号（含逗号字段加引号；字段内双引号双写；无 `\"` 反斜杠转义）。
- `native_dispatch_callsites.csv`：9 个 `address` 均为唯一 `0x`+8 位十六进制主体指令地址：`0x0827e375, 0x08282cc6, 0x0834b760, 0x081f0b04, 0x081f0de5, 0x081f0e5e, 0x0819ca99, 0x0819cae9, 0x0813ce30`；被调目标均在 note。
- 证据等级列：`death_chain_script_callsites.csv` 全部 `脚本实锤`；`native_dispatch_callsites.csv` 全部 `反汇编推断`；`native_fname_table.csv` 全部 `符号表实锤`。
- 计数分项和校验（从报告 §1.2 表格逐行复算）：raw=596、clean=530、decl=163、event=26、call=258、var=6、ref=77；`163+26+258+6+77=530` ✔，合计行与逐行和一致。
- 旧锚点/阶段式表述扫描：对 3 个旧锚点与阶段式关键词全量扫描 `code/`，仅命中 §9 返修说明中对返修前表述的引述（第 313–314 行）；§0–§8 正文与 4 个 CSV 均无命中。
- 只读边界：`git status --short` 仅 `code/` 下 5 个文件（本报告 + 4 CSV）修改；`game/`、`ref/`、`rebuild/`、`native/`、`runtime/` 无改动。