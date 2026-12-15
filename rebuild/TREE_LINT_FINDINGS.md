# 全树联合 lint 新 error 定性报告（第 6 步）

**日期：** 2026-12-16  
**编译状态：** **未编译**。本报告只记录 `usagi lint` 全树联合跑相对单包跑新出现的 error 及其查证，未改任何 `.uc`。

---

## 1. 联合跑实测

```bash
/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi \
  lint --no-config --color never --statistics <42 个 rebuild/<包> 目录> \
  > rebuild/lint_tree.txt 2>&1
```

| 指标 | 单包跑合计（修复后） | 全树联合跑 | 说明 |
|---|---:|---:|---|
| error | 0 | **20** | 全部是联合跑新增，单包跑时均为 0 |
| warning | 7253 + 273 = 7526 | 7526 | 与预期完全相等（273 = Postal2Game +271、MoreGame +2） |
| project classes | 各包之和 2312 + 12 恢复 = 2324 | **2324** | 期望值达成 |
| 继承项目外类的类数 | 单包跑 80+83+… | **5** | `TcpLink`×3、`UdpLink`×2，均为 `IpDrv` 缺源码所致 |

- 全树联合跑原始输出：`rebuild/lint_tree.txt`（23,175 字节 / 6,019 行）。
- 新增 error 分类：**C025 类型不匹配 18 条、C022 未声明名字 2 条**。

---

## 2. 新增 error 根因与逐条清单

### 2.1 C025 × 18 — 17 条 `UBrowser` + 1 条 `GameTypes`

#### A. UBrowser 的 17 条：`IpDrv` 缺源码导致的连锁类型错误

**根因：** `IpDrv` 在 `EditPackages` 中但 kizoky 无源码目录，`TcpLink`/`UdpLink` 无定义；`UBrowser` 中 `*Link` 类的继承链在联合跑时中断，于是 `Spawn(class'...Link')`（应返回 `Actor`）无法赋给更具体的 `Link` 变量，`Link != None` 也没有可用类型规则。这些代码在 `ref/v1407-stp/IpDrv/` 里有对应父类源码（`TcpLink.uc`、`UdpLink.uc`、`InternetLink.uc`），证明源码写法正确；单包 lint 时 usagi 不解析跨包父类所以未报错。**不改代码**，按 README §4.1 待 `IpDrv` 源码提供/ucc 实测后再复验。

证据：`ref/v1407-stp/IpDrv/Classes/TcpLink.uc:4`（`class TcpLink extends InternetLink`）、`UdpLink.uc:4`、`InternetLink.uc:5`；`decompiled_functions/postal2__IpDrv__336e7962ff4d/{TcpLink,UdpLink,InternetLink}/`；`rebuild/Engine/Classes/Actor.uc:1040` 的 `Spawn(class<actor> SpawnClass, ...) `。

| # | 位置 | 诊断 |
|---:|---|---|
| 1 | `rebuild/UBrowser/Classes/UBrowserGSpyFact.uc:14:48` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserGSpyLink>` |
| 2 | `rebuild/UBrowser/Classes/UBrowserGSpyFact.uc:34:5` | `no != takes a UBrowserGSpyLink and a None` |
| 3 | `rebuild/UBrowser/Classes/UBrowserHTTPFact.uc:14:48` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserHTTPLink>` |
| 4 | `rebuild/UBrowser/Classes/UBrowserHTTPFact.uc:35:5` | `no != takes a UBrowserHTTPLink and a None` |
| 5 | `rebuild/UBrowser/Classes/UBrowserIRCSystemPage.uc:92:5` | `no != takes a UBrowserIRCLink and a None` |
| 6 | `rebuild/UBrowser/Classes/UBrowserIRCSystemPage.uc:114:48` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserIRCLink>` |
| 7 | `rebuild/UBrowser/Classes/UBrowserIRCSystemPage.uc:147:5` | `no != takes a UBrowserIRCLink and a None` |
| 8 | `rebuild/UBrowser/Classes/UBrowserIRCSystemPage.uc:174:5` | `no != takes a UBrowserIRCLink and a None` |
| 9 | `rebuild/UBrowser/Classes/UBrowserLocalFact.uc:18:48` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserLocalLink>` |
| 10 | `rebuild/UBrowser/Classes/UBrowserLocalFact.uc:53:5` | `no != takes a UBrowserLocalLink and a None` |
| 11 | `rebuild/UBrowser/Classes/UBrowserServerList.uc:57:5` | `no != takes a UBrowserServerPing and a None` |
| 12 | `rebuild/UBrowser/Classes/UBrowserServerList.uc:74:54` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserServerPing>` |
| 13 | `rebuild/UBrowser/Classes/UBrowserServerList.uc:86:54` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserServerPing>` |
| 14 | `rebuild/UBrowser/Classes/UBrowserServerList.uc:106:17` | `no != takes a UBrowserServerPing and a None` |
| 15 | `rebuild/UBrowser/Classes/UBrowserServerList.uc:116:5` | `no != takes a UBrowserServerPing and a None` |
| 16 | `rebuild/UBrowser/Classes/UBrowserUpdateServerWindow.uc:34:5` | `no != takes a UBrowserUpdateServerLink and a None` |
| 17 | `rebuild/UBrowser/Classes/UBrowserUpdateServerWindow.uc:39:31` | `argument SpawnClass of Spawn is a class<Actor>, not a class<UBrowserUpdateServerLink>` |

#### B. GameTypes 的 1 条：跨包解析到 `exec Goto(String)`（同类误报）

**位置：** `rebuild/GameTypes/Classes/GameSinglePlayerDemo.uc:153:7`  
**诊断：** `argument LevelName of Goto is a string, not a name`  
**原文：** `state Running` 内 `Begin:` 标签后的 `Goto('Begin');`  
**定性：** usagi 语义误报，与第 3 步 `P2GameInfoSingle.uc` 的两处 C025 完全相同——built-in state-label jump `Goto('Begin')` 被解析成对 `exec function Goto(String LevelName)` 的调用。这里 `GameSinglePlayerDemo extends P2GameInfoSingle`（`rebuild/GameTypes/Classes/GameSinglePlayerDemo.uc:11`），单包 lint 时父类不在项目内所以未触发；联合跑把 `P2GameInfoSingle` 纳入项目后误报才出现。证据：`ref/v1407-stp/GameTypes/Classes/GameSinglePlayerDemo.uc:153`（官方 STP 同名类同样 `Goto('Begin');`）、第 3 步报告 `ERROR_FIX_REPORT.md` 第 [6]/[7] 条（`P2GameInfoSingle` 同源误报及 ignore 处理）。**不改代码**（不改合法 state 跳转、不加 ignore 注释，因铁律不改已修 7 包的 `.uc`，且本步只报告）；如后续允许改代码，可参照第 3 步加 `// usagi: ignore[C025]`。

### 2.2 C022 × 2 — WorkshopSample 未声明名字

| # | 位置 | 诊断 | 原文上下文 |
|---:|---|---|---|
| 1 | `rebuild/WorkshopSample/Classes/SamplePlayerMod.uc:191:54` | `MyHeadSkin isn't declared in SamplePlayerMod or any class it extends` | `class'Inventory.DudeClothesInv'.default.HeadSkin = MyHeadSkin;` |
| 2 | `rebuild/WorkshopSample/Classes/SamplePlayerMod.uc:219:53` | 同上 | `class'Inventory.CopClothesInv'.default.HeadSkin = MyHeadSkin;` |

**定性：** **真错误，但本步按铁律不改代码（只报告）。** `SamplePlayerMod` 声明的头部贴图变量是 `MyHeadSkins`（数组，`rebuild/WorkshopSample/Classes/SamplePlayerMod.uc:18`，在 145/152/153/154 行用 `MyHeadSkins[0]/[1]`）、另有 `MyGimpHeadSkin`（第 31 行），但**不存在**单数 `MyHeadSkin`。第 191、219 行用 `MyHeadSkin` 显然是拼写错误（应为 `MyHeadSkins[0]` 或新增对应单数变量，具体需查 v5100 行为/STP——该包 STP 1407 无同名类、decompiled 中也无 `SamplePlayerMod`）。单包 lint 时因 `Inventory` 类不在项目内，usagi 未检查 `.default` 赋值右侧；联合跑纳入跨包类后才检出。此处按任务书“定性不了/需改代码则先报告”处理，未改任何 `.uc`。

---

## 3. 结论

- 全树联合 lint 的 20 条新 error 中：17 条是 `IpDrv` 缺源码的连锁反应（1 类根因），1 条是已定性的 usagi 误报（同第 3 步 C025），2 条是 WorkshopSample 真错误（拼写 `MyHeadSkin`）。
- 本步**未改任何源码**：不改 ref/、不改 game/、不改已有 7 个副本、不改本步新增 35 个原样副本。
- 全树 `project: 2324 classes` 已达成；跨包继承未解析仅剩 `TcpLink`×3、`UdpLink`×2（缺 `IpDrv`）。
- 编译状态：**未编译**。上述 error 应在 ucc 到位后结合实际编译结果再处置；`error=0` 尚未在全树达成。
