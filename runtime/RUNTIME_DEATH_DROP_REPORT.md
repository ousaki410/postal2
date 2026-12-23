# 运行时验证第 7 步 — 实机死亡掉落/库存守恒逐项核对（RUNTIME_DEATH_DROP_REPORT）

**日期：** 2026-12-23（实机运行同日 10:24–11:03 CST）
**工程根：** `/home/ou/Projects/postal_rebuilt`
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`；fork 分支 `rebuild/stp-ucc-trial` 第 6 步 HEAD `08e30714c400d63afeee82d789097a27ea3a66af`（本步提交前）
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip 带 debug_info）；全部运行在副本 `runtime/gamecopy/`
**授权范围（沿用已批准范围）：** xdotool 按键注入 + 窗口/显示对齐；`game/` 只读；gdb 只观察（断点/读取寄存器与内存，**不改逻辑、不写内存**）；`.usa` 只看存在性/大小/时间/哈希/复制，**禁止解析内容**；不修改 `native/` 或 GUR 权威登记。
**证据等级：** `实测`（本步真实执行并观察）、`推断`（由源码/日志/已观测事实推导）、`未验证`（未实测/未被断点覆盖）。
**登记边界：** 本步只新增运行时证据。GUR-061 维持 `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED`；GUR-026/087 权威登记**未修改**。

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| 实机触发玩家死亡 | **能**——控制台 `Summon FX.GrenadeHeadExplosion`（作弊；Damage=1000/Radius=800/DudeSuicideDamage）；`TakeDamage` 926 一击把 Health 从 300 打到 −626 | 实测 |
| 死亡调用链 | `CheckHurtRadius`→`TakeDamage`(×6 命中)→`PlayHit/TakeHit`→`BasePeople.Died`→`Postal2Game.Died`→`PreventDeath`(入口 ReturnValue=False)→`GameInfo.Killed`→`Score*`→`DiscardInventory`，全部由 gdb 命中序列记录 | 实测 |
| “是否先 TossWeapon” | **不是全局先抛武器**：`DiscardInventory` 按 inventory 链从头到尾顺序处理；当前手持 `MachineGunWeapon12` 直到第 12/21 项（#0493–#0499，t=4.705）才走 `TossWeapon`；此前 9 项弹药/武器、Stat/Map、Money 已处理 | 实测 |
| 库存是 Destroy 还是 Drop | **两者都发生但绝大多数是 Destroy**：21 项中 18 项直接 `exec_destroy(DiscardInventory)`/或 `UsedUp` 后销毁；MoneyInv 因 `P2PowerupInv.DropFrom` 的 Money 例外 spawn 了 `MoneyPickup0`，随后自身 `ReduceAmount(0)`→`UsedUp`→Destroy；catinv 例外 spawn 活体 `CatPawn0`+`AWCatController3`，随后 `ReduceAmount(1)`→`UsedUp`→Destroy。武器虽然先走 `TossWeapon`/`TossThisInventory`→`DropFrom`，但 `P2Weapon.DropFrom` 的 Health<=0 守卫使 spawn 提前返回，随后仍 Destroy | 实测 |
| DropFrom 死亡守卫 | **实测命中**：MachineGun/Grenade/Pistol 都观测到 `Inventory.DropFrom`→`Postal2Game.DropFrom` 入口，但无 `exec_spawn`/`spawn_actor` 跟进，紧接 `exec_destroy(DiscardInventory)`；符合 `P2Weapon.uc:625` 守卫 | 实测（守卫效果）/ 源码对应 `推断` |
| 地面 Pickup 清点 | 死亡前 77 → 死亡后 probe 中 80；新增只有 `MoneyPickup0`、`PickupHitPuff0`、`PickupHitPuff1`；原 77 个地址/类别全部仍在且位置/类别无变化 | 实测 |
| 新增物最终去向 | **不守恒**：`MoneyPickup0` 虽在 trace 结束时仍存活（`AmountToAdd=20`、`bPersistent=True`、`DropperController=AWDudePlayer2`），但 10:53:56 probe 已 `bDeleteMe=True`；`CatPawn0` Health=−35、`bDeleteMe=True` 且同址出现 `CatExplosion0`；两个 `PickupHitPuff` 也 `bDeleteMe=True`。游戏日志还有 `BystanderController ... Var Focus is invalid (MoneyPickup0 was deleted)` | 实测（状态）；删除原因 `推断`/`未验证` |
| 尸体/ragdoll | 死亡覆盖层实测；`PlayDying`→`AllowRagdoll`(入口 False)→`ChopInHalf` 分尸→新 `AWPostalDude3`（Health=0,bPlayer=False）、`AWDudeHead`、`TorsoGuts`、`Stump`、`DeadDudeMarker`/`DeadBodyMarker`，`AddDeadBody`；截图可见残肢与 “Press [Space] to load your most recent game.”。尸体随后随读档/关卡卸载成为旧世界残留对象 | 实测 |
| GUR-026（30 条原生销毁声明） | **部分进展**：Pawn 死亡端的 `exec_destroy`→`Destroyed`→`DestroyAllInventory` 相关销毁路径在实机命中；但 30 条逐条完整证明属静态全量工作，本步不关闭 | 部分实测 / 关闭 `未验证` |
| GUR-087（对象守恒） | **不能关闭且发现不守恒证据**：死亡端 21 项库存全数销毁/清空；唯一 Money pickup 与 Cat 掉落物最终被删，无稳定新增存活 Pickup；不能声称“掉落守恒” | 实测（本场景）/ 全子系统 `未验证` |
| .usa | 仅 stat/hash；Save20 未变；Save21 于 10:33:57 自动重写（size 16224813, sha256 2d916c…），**内容未解析** | 实测 |

---

## 1. 实验设置、触发方式与授权边界

### 1.1 运行方式（实测）
- 游戏进程 PID 3663951，`./postal2-bin -log`，窗口 `0x01800017`；运行副本 `runtime/gamecopy/`。
- 显示设置未改；截图方式为 `wmctrl -i -a 0x01800017` 激活游戏窗口后 `import -window root` + `convert -crop 1024x768+0+512 +repage`（直接 `import -window 0x01800017` 曾 SIGSEGV）。此点与第 6 步一致。
- gdb 以 `-batch -p 3663951` attach，仅用断点/Python `read_memory` 读取，不调用任何写内存/改寄存器命令；trace 结束自动 detach。
- 观测脚本：`runtime/logs/trace_death.gdb`、`runtime/logs/run_death.sh`；死亡后只读 probe：`probe9.gdb`/`probe10_post.gdb`/`probe11_money.gdb`/`probe12_now.gdb`/`probe13_state.gdb`。

### 1.2 触发路径（实测，作弊触发）
- 前置作弊注入 21 项库存（日志 1090–1111 `CheatUsed: IWant ...`），仅用于构造基线；不属自然游玩。
- 10:51 左右控制台 `Summon FX.GrenadeHeadExplosion`（trace #0202）；日志 1117 `CheatUsed: Summon FX.GrenadeHeadExplosion`，1118–1119 `PLAYER USED CHEATS` / `PLAYER CHEATED`。
- 生成 `suburbs-3.GrenadeHeadExplosion0`（trace #0203，loc=(3526.01,−12304.10,−4278.16)，owner/instigator/tag=None）；约 0.8 s 后 `CheckHurtRadius`（#0315）造成 926 伤害（DamageType `BaseFX.DudeSuicideDamage`）。
- **限制：** 这是作弊触发（自杀类伤害），未做 NPC 死亡对照，也未做自然死亡/其他 DamageType 对照；结论只覆盖此路径（`实测`+限制声明）。

---

## 2. 观测方法

### 2.1 时间线（实测，详见 `runtime/logs/step7_timeline.txt`）

| 时刻（CST） | 事件 |
|---|---|
| 10:24:52 | 游戏启动 |
| 10:33:57 | Save21 自动存档写入（日志 1072），stat/hash 归档 |
| 10:46:25 | 死亡前 probe：`predeath_probe9.txt`（玩家 Health=300/Inventory=21/Weapon=MachineGun；地面 Pickup=77） |
| ~10:51 | gdb attach；`ARMED`；控制台触发 Summon；trace 覆盖 t=0.368–6.292 s |
| 10:51:36–10:52:18 | `r5_death_00..13.png` 连拍 |
| 10:52:37 / 10:53:20 | `now_after.png`/`now2.png`：死亡覆盖层 “Press [Space] to load your most recent game.” |
| 10:53:39 | 日志 1140 `GameOverRestart is happening while Dead.` → 1141 `LoadMostRecentGame(): Slot=21` → 1142 `LoadGame(): Slot=21` → 1157 `LoadMap: ..\Save\Save21.usa?...?load` |
| 10:53:56 | `postdeath_probe10.txt`（脚本只统计 `suburbs-3`；仍见旧世界死亡对象，MoneyPickup0/CatPawn0 已 `bDeleteMe`） |
| 10:55:50 | `postdeath_money_probe11.txt`（看到新 `Package1` 读档对象与旧对象并存） |
| 10:56:59 | `post_now2.png`：读档完成，HUD/手持武器恢复，`Package1.AWDudePlayer2` 为活动控制器 |
| 10:57–10:58 | `probe12/13`：确认 `Package1.AWPostalDude2` Health=300 且有 Inventory/Weapon/SelectedItem；旧 `suburbs-3` 对象成残留 |
| 11:03:25 | 游戏进程退出，日志 flush 到 113156 bytes |

**关于 `GameOverRestart` 触发来源：** Space 默认绑定 `GameOverRestart`（`rebuild/Shell/Classes/MenuControlsEdit.uc:1804`；当前 `User.ini:142` 也含 `Space=Jump | GameOverRestart | WantsToSkip`）。死亡覆盖层确实提示按 Space；本轮 trace 未对键盘/exec 做断点，因此**究竟是注入 Space、自动死亡计时还是其他输入触发，标为 `未验证`**；可确认的是日志出现该 exec 后的完整读档链（`实测`）。

### 2.2 命中序列与关键参数（实测，摘录 `runtime/logs/death_trace.log`）

| seq @ t | 命中 | 关键参数/状态 |
|---|---|---|
| #0202 @2.587 | `exec_spawn uf=Summon` | ClassName=0x3e032d40 |
| #0203 @2.588 | `spawn_actor` | `FX.GrenadeHeadExplosion`, loc=(3526.01,−12304.10,−4278.16) |
| #0315 @3.304 | `CheckHurtRadius` | DamageAmount=1000, Radius=800, DamageType=`DudeSuicideDamage`, MomMag=6e+04 |
| #0316 @3.306 | `execHurtRadiusEX` | 同上 |
| #0322–#0327 @3.320–3.327 | `TakeDamage` ×6（BasePeople/MultiBase/Postal2Game 多层） | Damage=926, HitLocation=(3530.48,−12300.81,−4314.53), Momentum=(6749.46,4981.99,−54953.91) |
| #0328–#0331 | `AcceptHit`/`ModifyDamageByBodyLocation`/`ReduceDamage`/`InGodMode` | 入口 ReturnValue 均为初值，**不能当返回值** |
| #0332–#0352 @3.389–4.459 | `PrioritizeArmor` 遍历 21 项 inventory | 逐项记录 Ammo/Amount/PickupAmmoCount |
| #0353 @4.462 | `PlayHit` | 此时 Health 已 −626 |
| #0358/#0359 @4.470–4.471 | `BasePeople.Died` ×2 | Killer=None, DamageType=DudeSuicideDamage |
| #0361 @4.474 | `Postal2Game.Died` | 同上 |
| #0362 @4.475 | `CheckForErrandCompleteOnDeath` | Killer=None（日志随后 `end_day` trigger 启动） |
| #0363 @4.477 | `PreventDeath` | Killed=AWPostalDude2, Killer=None（入口 ReturnValue=False，caveat） |
| #0364 @4.478 | `GameSinglePlayer.Killed` | Killer=None, Killed=Controller AWDudePlayer2, KilledPawn=AWPostalDude2 |
| #0365–#0370 | `BroadcastDeathMessage`/`ReceiveLocalizedMessage`/`KillEvent`/`ScoreKill`/`ScoreEvent(Points=−1)` | — |
| #0371 @4.505 | `DiscardInventory(Other=AWPostalDude2)` | 开始逐项处理 21 项 |
| #0372 @4.506 | `DropArmorDead` | **STUB**（无掉落） |
| #0460–#0490 @4.612–4.701 | Money 例外 | `DropFrom StartLocation=(3544.45,−12293.48,−4335.96)`→`exec_spawn`→`Inventory.MoneyPickup` @loc 同值；`InitDroppedPickupFor` 中 `AmountToAdd` 入口 10→最终 **20**；`bPersistent=True`, `DropperController=AWDudePlayer2`；MoneyInv `ReduceAmount(0)`→`UsedUp`→Destroy；`DiscardPowerupVerify checkamount=20` |
| #0491–#0518 @4.702–4.729 | 当前武器 `TossWeapon` | `GameTypes.TossWeapon`→`Postal2Game.TossWeapon(TossVel=(0,0,0))`→`ForceEndFire(PickupAmmoCount=1)`→`Inventory.DropFrom(StartLocation=(3529.79,−12301.31,−4335.96))`→`Postal2Game.DropFrom` **无 spawn**→`exec_destroy(DiscardInventory)`；附件 MachinegunAttachment25/MachineGunMuzzleFlash25 亦销毁 |
| #0524–#0546 | GrenadeWeapon + 弹药 | `TossThisInventory`→`ForceEndFire`→`DropFrom((3544.46,−12299.15,−4335.96))` **无 spawn**→Destroy；`GrenadeAmmoInv0`(4/50) Destroy |
| #0547–#0577 | catinv0 | `DropFrom StartLocation=(3528.15,−12296.16,−4335.96)`→`spawn_actor People.CatPawn loc=(3456.09,−12355.71,−4291.96)`（非 Pickup）→`spawn_actor People.AWCatController loc=(3536.55,−12296.33,−4363.96)`→`ReduceAmount(UseAmount=1, NewSkin=AnimalSkins.Cat_Orange)`→`UsedUp`→Destroy→`DiscardPowerupVerify checkamount=1` |
| #0578–#0631 | Crack/Newspaper/Pistol | 各自 `DropFrom` 入口但**无 spawn**，随后 Destroy；PistolBulletAmmoInv35(9/500) Destroy |
| #0635–#0743 | `NotifyKilled` 广播 | Killer=None, Killed=Controller AWDudePlayer2, Other=Pawn AWPostalDude2，面向 GameInfo/各 AI Controller/AWCatController3 |
| #0746–#0959 @5.089–5.862 | 尸体/分尸 | `ForceDeathUpdate`→`PlayDying`(HitLoc 同 TakeDamage)→`AllowRagdoll`(入口 False)→`GetKarmaSkeleton`/`GetNewRagdollSkel`→`HandleExplosionDead`→`ChopInHalf`×2→spawn LimbExplode/Stump/TorsoGuts/AWPostalDude3(Health=0,bPlayer=False)/AWDudeHead→`PlayDying` on AWPostalDude3(ScytheDamage)→`AttachBloodEffectsWhenDead` spawn BloodBodyFeeder→`DeadBodyMarker`/`AddDeadBody`/`DeadDudeMarker`/`TriggerEvent(PlayerDied)` |
| #1017/#1018 @6.280/6.292 | `RenderOverlays` / `TRACE_OFF` | reason=post_playd_1.2s, hits_active=5130, seq=1018 |

**Caveat（实测方法论）：** 在 gdb 断点入口打印的 `ReturnValue`/`out` 参数是**入口初值**，不是函数返回值。因此 `PreventDeath`/`AllowRagdoll`/`ValidTouch`/`HasAmmo` 的 `ReturnValue=False` 不能解读为“函数返回 False”。`DiscardPowerupVerify` 的入口 `checkamount` 才是前一 `DiscardPowerupStart` 的输出（对可堆叠项可借此确认转移量）。

---

## 3. 死亡前后逐项核对表（全部 `实测`）

### 3.1 手持武器与 21 项库存去向

基线来自 `predeath_probe9.txt`（Player `AWPostalDude2` 0x52b04400，Inventory count=21，Weapon=`MachineGunWeapon12` 0x4ccff4e0，SelectedItem=`MapInv1`）；去向来自 `death_trace.log` seq 与 `exec_destroy` 调用点。

| # | 库存项（死亡前） | 关键值 | 死亡时路径（t≈4.5–4.96） | 最终去向 | 等级 |
|---|---|---|---|---|
| 0 | MatchesAmmoInv2 | Ammo 0/0, infinite | `exec_destroy(DiscardInventory)` #0373→`Destroyed` | 销毁 | 实测 |
| 1 | MatchesWeapon2 | bCanThrow=False | `ForceEndFire`→`exec_destroy` #0379 | 销毁 | 实测 |
| 2 | FootAmmoInv2 | Ammo 0/0 | `exec_destroy` #0386 | 销毁 | 实测 |
| 3 | UrethraAmmoInv194 | Ammo 20/20 | `exec_destroy` #0391 | 销毁 | 实测 |
| 4 | UrethraWeapon2 | PickupAmmoCount=7, bCanThrow=False | `ForceEndFire`→`exec_destroy` #0397（无 DropFrom） | 销毁 | 实测 |
| 5 | HandsWeapon194 | bCanThrow=False | `ForceEndFire`→`exec_destroy` #0405 | 销毁 | 实测 |
| 6 | CellPhoneAmmoInv154 | Ammo 0/0 | `exec_destroy` #0412 | 销毁 | 实测 |
| 7 | CellPhoneWeapon154 | bCanThrow=False | `ForceEndFire`→`exec_destroy` #0418 | 销毁 | 实测 |
| 8 | HandsAmmoInv194 | Ammo 0/0 | `exec_destroy` #0425 | 销毁 | 实测 |
| 9 | StatInv1 | Amount=0 | `DiscardPowerupStart(0)`→`TossThisInventory`→`DiscardPowerupVerify(checkamount=1)`→`exec_destroy` #0435 | 销毁，无 spawn | 实测 |
| 10 | MapInv1（SELECTED） | Amount=0 | 同上，`NextItem`/`SelectNext` 后 `exec_destroy` #0445 | 销毁，无 spawn | 实测 |
| 11 | MoneyInv26 | Amount=20 | `DiscardPowerupStart(0)`→`TossThisInventory`→`P2PowerupInv.DropFrom` **Money 例外**（`P2PowerupInv.uc:497` 对 Dude Health<=0 但 `IsA('MoneyInv')` 不 return）→`spawn_actor Inventory.MoneyPickup` #0462→`InitDroppedPickupFor`（AmountToAdd 10→20、bPersistent=True、DropperController=AWDudePlayer2）→`ReduceAmount(0)`→`UsedUp`→`exec_destroy` #0487→`DiscardPowerupVerify checkamount=20` | 原 MoneyInv 销毁；其 20 金额转到 `MoneyPickup0`，但该 pickup 后续也被删（见 §3.2） | 实测 |
| 12 | **MachineGunWeapon12（CURRENT）** | PickupAmmoCount 0→1, Ammo 35/400 | `HasAmmo`→`GameTypes.TossWeapon`→`Postal2Game.TossWeapon(TossVel=0)`→`ForceEndFire`→`Inventory.DropFrom`→`Postal2Game.DropFrom`（Health<=0 守卫，**无 spawn**）→`exec_destroy` #0499；附件与 `MachineGunBulletAmmoInv12`(35/400) #0519 销毁 | 武器与弹药都销毁；未产生武器/弹药 pickup | 实测 |
| 13 | MachineGunBulletAmmoInv12 | Ammo 35/400 | `exec_destroy` #0519 | 销毁 | 实测 |
| 14 | GrenadeWeapon0 | PickupAmmoCount 0→1 | `TossThisInventory`→`ForceEndFire`→`DropFrom((3544.46,−12299.15,−4335.96))` **无 spawn**→`exec_destroy` #0533 | 销毁 | 实测 |
| 15 | GrenadeAmmoInv0 | Ammo 4/50 | `exec_destroy` #0542 | 销毁 | 实测 |
| 16 | catinv0 | Amount=1, bThrowIndividually=True | `DiscardPowerupStart(0)`→`TossThisInventory`→`catinv.DropFrom` **spawn 活体 CatPawn0**（`CatInv.uc:243`，非 Pickup）+ `AWCatController3`→`ReduceAmount(1, NewSkin=Cat_Orange)`→`UsedUp`→`exec_destroy` #0569→`DiscardPowerupVerify checkamount=1` | 原 catinv 销毁；活的 CatPawn0 后续死亡（见 §3.2） | 实测 |
| 17 | CrackInv0 | Amount=1 | `DropFrom((3543.99,−12300.22,−4335.96))` **无 spawn**→`exec_destroy` #0584 | 销毁 | 实测 |
| 18 | NewspaperInv0 | Amount=1 | `DropFrom((3528.76,−12293.17,−4335.96))` **无 spawn**→`exec_destroy` #0600 | 销毁 | 实测 |
| 19 | PistolWeapon35 | PickupAmmoCount 0→1 | `TossThisInventory`→`ForceEndFire`→`DropFrom((3528.39,−12294.34,−4335.96))` **无 spawn**→`exec_destroy` #0620 | 销毁 | 实测 |
| 20 | PistolBulletAmmoInv35 | Ammo 9/500 | `exec_destroy` #0630 | 销毁 | 实测 |

**清点结论（实测）：** 21/21 项库存对象在死亡过程中全部被 `Destroy`/`UsedUp` 销毁或从玩家链上移除；死亡后 probe 中玩家 `Inventory count=0, head=0`、`Weapon=None`、`SelectedItem=None`（`postdeath_probe10.txt` PAWN#1）。`DiscardInventory` 末尾清空三个字段的源码行为（`P2GameInfo.uc` `:995-997`）与实测一致。**没有任何武器/弹药/Stat/Map/Crack/Newspaper Pickup 被 spawn**（trace 中 `spawn_actor` 清单仅 MoneyPickup、CatPawn、尸体相关、ScriptedTrigger）。

**“是否先 TossWeapon”明确回答（实测）：** 否。`TossWeapon` 只在处理到第 12 项当前武器时调用一次；其余可投掷武器走 `TossThisInventory`；弹药/Stat/Map 等根本不走 toss。`DiscardInventory` 是“按 inventory 链顺序处理并逐项 Destroy”，不是“先统一抛出手持武器再清库存”。

### 3.2 地面 Pickup 差异与新增物去向（实测）

`predeath_probe9.txt`：Pickup=77；`postdeath_probe10.txt`：Pickup=80。按地址集合比对：
- 仅 post 新增 3 个：`MoneyPickup0`（0x3e130190）、`PickupHitPuff0`（0x4c9e5080）、`PickupHitPuff1`（0x4cd6df30）。
- 仅 pre 存在 0 个；原 77 个地址/类别/位置在 post 中全部存在且无变化（脚本比对 `only_pre=[]`、`same_addr_class_diff=[]`）。
- 三个新增物在 10:53:56 probe 中**全部 `bDeleteMe=True`**：
  - `MoneyPickup0`：loc=(3625.63,−12451.24,−4427.96)、vel=0、`AmountToAdd=20.0`、`InventoryType=Inventory.MoneyInv`、`bPersistent=True`、`DropperController=AWDudePlayer2`、`Inventory=0`、`bDeleteMe=True`。
  - `PickupHitPuff0` @ (3621.27,−12435.77,−4426.35)、`PickupHitPuff1` @ (3625.63,−12451.24,−4427.96)；两者 `bDeleteMe=True`。源码 `P2PowerupPickup.HandleBounceEffects`（`:510-520`）在拾取物首次落地时 spawn `PickupHitPuff`，故 puff 本身是短生命周期特效，不等于“掉落物”。
- 游戏日志 1124/1129–1132：`BystanderController50/94 ... Var Focus is invalid (MoneyPickup0 was deleted)`，证明 `MoneyPickup0` 在 probe 前已被删除且 NPC AI 仍持有失效引用。
- trace 中 MoneyPickup0 在 #0758/#0759/#0760（t≈5.107–5.109）被死亡玩家 touch，`ValidTouch`→`CheapBounce`；#0893–0895、#0920–0922 被 `AWPostalDude3` touch 同样 bounce；#0994–0996（t≈5.978–5.980）仍在 Tick/Timer，`AmountToAdd=20, bPersistent=True, DropperController=0x521cffc0`。**trace 结束（6.292 s）时它尚未删除**；删除发生在此后到 probe 之间（未加断点覆盖 → 原因 `未验证`）。
  - `推断`：给出的日志警告与 `P2PowerupPickup.Touch` 中 NPC 可拾取（`ValidTouch` 对有 Controller/Health>0 的 NPC 可返回真）→`SpawnCopy`→`SetRespawn`→`RespawnTime=0` 导致 `Destroy()` 的路径相符；即钱可能被路过 NPC 捡走。但未在 NPC 的 inventory 链中定位到该 20 金额（probe11 中旧 `MoneyInv26` 已销毁、无玩家持有），故**不把“被 NPC 拾取”写成实测**。
- `CatPawn0`（0x52bafeb0）：probe10/11 中 Health=−35、`bDeleteMe=True`、flags=0xc2800041、loc=(3260.26,−12072.86,−4410.81)、vel=(−136.66,460.11,0)；同址存在 `CatExplosion0`（0x4cda2510，`FX.CatExplosion`，`bDeleteMe=True`）；`AWCatController3`（0x51ea3130）也 `bDeleteMe=True`。`CatPawn.TryToChunk` 对 `ExplodedDamage` 会调用 `ChunkUp`（`CatPawn.uc:509–547`）spawn `CatExplosion` 并 `Destroy()`——这与观测一致，但**具体伤害来源未被 trace 捕获**（trace 在 cat 死亡前结束）→ 原因 `未验证`。
- 另一个既有 `CatPawn2`/`AWCatController2` 仍存活；新 cat 不是稳定掉落物。

**守恒判定（实测）：** 若以“死亡前玩家库存 21 项 + 地面 77 Pickup”为基线：21 项库存全部销毁；地面新增 3 个对象最终全部 `bDeleteMe=True`，稳定存活新增 Pickup = **0**。因此本场景**死亡掉落不守恒**（物品的总量/价值没有被保留为可拾取物或玩家库存）。`推断`：这是脚本层死亡守卫（`P2Weapon.DropFrom` 对 Dude Health<=0 提前返回）+ 掉落后被 NPC/环境二次消费共同作用；但二次消费原因未实测闭环。

### 3.3 尸体留存与 ragdoll（实测）
- trace #0746–#0959 记录 `PlayDying`/`AllowRagdoll`/`ChopInHalf`/`AddDeadBody` 链；`ChopInHalf` 分尸产生 `LimbExplode`、`Stump`、`TorsoGuts`、`TorsoGutsCurl`、`TorsoGutsSnake`，继而新 `AWPostalDude3`（Health=0, bPlayer=False, instigator=AWPostalDude2）、`AWDudeHead`、`DeadDudeMarker`、`DeadBodyMarker`、`BloodBodyFeeder`。
- `AllowRagdoll` 入口 ReturnValue=False（入口初值 caveat），但实测仍走 `GetKarmaSkeleton`/`GetNewRagdollSkel`/`FinishedWithRagdoll` 路径 → 该 DamageType 下 ragdoll 未被采用，而由分尸替代（`推断`）。
- 截图 `r5_death_00..13.png`、`now_after.png`、`now2.png` 与 `death_montage.png`：可见地面躯干/头/四肢/血迹与死亡覆盖层（实测）。
- 死亡后 probe：`AWPostalDude2` Health=−626, bPlayer=True, Weapon=None, Inventory=None, `bCanPickupInventory=False`；`AWPostalDude3` Health=0, bPlayer=False；控制器 `AWDudePlayer2` Pawn=0, `bDeleteMe=True`。尸体对象在旧 `suburbs-3` 包中仍可读，但在读档后被新 `Package1` 活动世界取代（实测，见 §3.4）。

### 3.4 死亡后的读档与状态边界（实测）
- 10:53:39 日志：`GameOverRestart is happening while Dead.` → `LoadMostRecentGame(): Slot=21` → `LoadGame(): Slot=21` → `PreTravel` → `SendPlayerTo(): discarded TheGameState` → `Browse Index.fuk?...?load=21` → `LoadMap: ..\Save\Save21.usa?...?load` → 1308 `Package1.GameSinglePlayer1 PostTravel(): Loaded a saved game (using the loaded GameState)`。
- 10:53:56 probe10 的脚本**只筛选 `suburbs-3`**，因此只看到旧世界死亡对象；10:55:50 probe11 与 10:57–10:58 probe12/13 看到新 `Package1` 对象：`Package1.AWDudePlayer2` 活动控制器（Pawn 有效），`Package1.AWPostalDude2` Health=300, bPlayer=True，Inventory/Weapon/SelectedItem 非空；`post_now2.png` 为已恢复的存活 HUD。**因此不能把 10:53:56 的旧死亡对象状态描述成“读档后仍稳定保留的死亡状态”**——那是旧包残留对象，活动世界已换成读档后的 `Package1`（实测）。
- `GameOverRestart` 触发输入来源 `未验证`（见 §2.1）。

---

## 4. GUR-026 / GUR-087 死亡端进展分级

| GUR | 原状态 | 本步实测进展 | 分级 |
|---|---|---|---|
| GUR-026（30 条原生销毁声明是否证明完整销毁） | 静态销毁端已闭，运行时结果未验证（`native/NATIVE_DESTROY_REPORT.md:409`） | 实机命中 `exec_destroy(uf=DiscardInventory)`×19 + `UsedUp`×3 + `Destroy`/`Destroyed` 事件、`DestroyAllInventory` 相关清空（`P2Pawn.Destroyed` 源码路径），以及附件 `MachinegunAttachment`/`MuzzleFlash` 的销毁。证明本场景 Pawn→Inventory 销毁链在运行时确实执行；但 30 条声明逐条核对不在本步范围 | **部分进展（死亡端已实测，整体未关闭）** |
| GUR-087（对象守恒/生命周期完整性） | 不能静态关闭，须运行时（`native/NATIVE_SPAWN_REPORT.md:381` / `NATIVE_DESTROY_REPORT.md:411`） | 本场景得到**不守恒的反例证据**：21 项库存全销毁；唯一掉落的 Money pickup 与 Cat 掉落物最终 `bDeleteMe=True`；0 个稳定新增可拾取物；尸体/残肢随读档成为旧包残留。生成-销毁在对象级有命中，但“子系统级守恒”不成立 | **不能关闭；发现死亡端不守恒证据（场景级实测，全子系统未验证）** |
| GUR-061（跨旅行指针同一性） | `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` | 本步未修改；读档后活动对象为新建 `Package1.*`（与第 6 步“指针不保持”一致） | 维持原状态 |

**建议口径（不写入权威登记）：** GUR-026 可从“运行时未验证”细化为“Pawn 死亡/库存销毁子路径已有实机证据”；GUR-087 维持不能关闭，并新增“死亡掉落场景实测不守恒”的证据条目。权威登记变更须另行授权。

---

## 5. 铁律遵守核查（实测）

| 铁律 | 本步情况 |
|---|---|
| `game/` 本体只读，只在 `runtime/gamecopy/` 运行 | `git status --short game/` 空；`game/` 未跟踪（基线 1151 文件）且 `git diff --stat HEAD -- game/` 空（`runtime/logs/step7_audit.txt`） |
| gdb 只观察，不修改逻辑/不写内存 | 全部 gdb 脚本仅断点 + `read_memory`；trace 自动 detach；无写内存/寄存器命令 |
| `.usa` 只看生成/大小/落点/哈希 | `runtime/logs/step7_save_stat_sha.txt` 仅 stat/sha256；未解析内容；未把 `.usa` 内容用于结论 |
| 结论标注 `实测`/`推断`/`未验证` | 本报告每段/表均标注；限制单列 |
| 不修改 `native/` 与 GUR 权威登记 | `git status --short native/` 空；GUR-061 维持原状态；GUR-026/087 仅建议口径 |
| 触发方式合法性 | 使用已批准的 xdotool 注入；作弊 `Summon`/`IWant` 明确标注；未引入新工具；显示未改 |

---

## 6. 交付物清单

- 报告：`runtime/RUNTIME_DEATH_DROP_REPORT.md`（本文件）
- 日志：`runtime/logs/death_trace.log`（1041 行核心 trace）、`trace_death.gdb`、`run_death.sh`、`trace_gdb.out`、`predeath_probe9.txt`、`probe9.gdb`、`postdeath_probe10.txt`、`probe10_post.gdb`、`postdeath_money_probe11.txt`、`probe11_money.gdb`、`now_probe12.txt`/`probe12_now.gdb`、`now_probe13.txt`/`probe13_state.gdb`、`run5.log`（完整游戏日志快照，1565 行）、`step7_timeline.txt`、`step7_save_stat_sha.txt`、`step7_audit.txt`
- 截图：`runtime/evidence/step7/death_montage.png`、`r5_death_00.png`/`04`/`08`/`13`、`now_after.png`、`now2.png`、`post_now2.png`、`r5_pre_now2.png`、`r5_w4b.png`

---

## 7. 限制与未验证项（诚实声明）

1. **作弊触发，非自然死亡**：`IWant` 构造 21 项库存 + `Summon FX.GrenadeHeadExplosion` 自杀伤害；未做 NPC 死亡、武器击杀、其他 DamageType 对照。结论只对这条路径为 `实测`。
2. **trace 窗口有限**：t=0.368–6.292 s；`MoneyPickup0` 删除、`CatPawn0` 死亡、`GameOverRestart` 输入均发生在窗口之外（`未验证` 具体原因）。`ReturnValue`/out 参数为入口初值，不能当返回值。
3. **Pickup 删除原因**：`bDeleteMe=True` 与日志警告为 `实测`；“被 NPC 拾取/被环境销毁”为 `推断`，未在 NPC inventory 中闭环定位 20 金额（`未验证`）。
4. **Cat 掉落物不是 Pickup**：`CatInv.DropFrom` spawn 的是活体 `CatPawn`，随后死亡/`bDeleteMe`；不能计为“地面 Pickup 掉落成功”。
5. **读档事件与死亡状态要区分**：10:53:39 之后活动世界是 `Package1`（读档后），旧 `suburbs-3` 死亡对象为残留；不可写成“读档后死亡状态稳定保留且新 pickup 留存”。
6. **`.usa` 内容未解析**：只做 stat/sha；Save21 在死亡前 10:33:57 已被自动存档改写，不能把读档后状态变化归因于死亡瞬间的 `.usa` 写入。
7. **GUR 权威登记未修改**：关闭分级只是证据建议，不是登记变更。
8. **游戏在 11:03:25 退出**，日志 flush 后的完整版本见 `runtime/logs/run5.log`；`post_now2.png` 等截图为退出前采集。

---

## 8. 最终结论（`实测`，带上述限制）

实机死亡链与 21 项库存逐项去向已被 gdb 完整命中：死亡时**不是**先抛手持武器；`DiscardInventory` 顺序处理，当前机枪走一次 `TossWeapon`，其余走 `TossThisInventory`/直接 Destroy；所有武器与常规 powerup 的 `DropFrom` 因 Health<=0 守卫提前返回（无 Pickup spawn），随后全部 Destroy。Money 与 Cat 是脚本例外：Money 生成 `MoneyPickup0`（最终 AmountToAdd=20、bPersistent=True、DropperController=玩家控制器），Cat 生成活体 `CatPawn0`。但后续 probe 显示这两个新对象及两个 `PickupHitPuff` 全部 `bDeleteMe=True`，稳定新增可拾取物为 0，故**本场景死亡掉落不守恒**。GUR-026 死亡端有实测进展但未关闭；GUR-087 不守恒且不能关闭；GUR-061 维持原登记。`game/`、`native/`、GUR 权威登记均未修改。
