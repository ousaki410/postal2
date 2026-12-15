# POSTAL 2 完整编译树 MANIFEST

**日期：** 2026-12-16  
**底座：** `ref/v1407-kizoky/`（只读，未修改）  
**编译状态：** **未编译**；本清单只核对源码副本与 usagi lint 数据。

---

## 1. 汇总对账

| 指标 | 实测值 | 对账 |
|---|---:|---|
| 包目录数（含 `Classes/`） | 42 | 与第 4 步普查一致 |
| `.uc` 总数 | 2324 | 与第 4 步普查一致 |
| 原样拷贝包数 | 35（1685 个 `.uc`） | 本步新增，`diff -rq` 逐包验证 `.uc` 逐字节一致 |
| 已修副本包数 | 7（639 个 `.uc`） | 第 3/5 步产出，本步未改 |
| 单包 lint error 合计 | 0 | 35 原样包在第 4 步普查中 error=0；7 已修包在第 3/5 步 after lint 中 error=0 |
| 全树联合 lint error | 见 `lint_tree.txt`（本文件 §3 记录实测） | 本步新增 |

### 1.1 新增 35 包原样拷贝验证结果

对 35 个新包逐一执行 `diff -rq ref/v1407-kizoky/<包>/Classes rebuild/<包>/Classes`，差异仅为未拷贝的非 `.uc` 条目（`.upkg`、`vssver.scc`、`*.uc.simple`、`*.int`），所有 `.uc` 逐字节一致；另用 Python 逐包比对 `.uc` 文件名集合与内容哈希，结果 **35/35 包 PASS，0 失败**。

---

## 2. 逐包清单

来源：原样 = 本步从 kizoky 原样拷贝；已修 = 第 3/5 步副本（本步未改）。error 数取各包最新一次单包 lint（原样包取第 4 步 `lint_all/<包>.txt`，已修包取第 3/5 步 after 输出）。

| # | 包 | `.uc` 数 | 来源 | 单包 error | 单包原始输出 |
|---:|---|---:|---|---:|---|
| 1 | AIPack | 44 | 已修（第 5 步） | 0 | `lint_fix_all/AIPack_after.txt` |
| 2 | AWEffects | 53 | 原样 | 0 | `lint_all/AWEffects.txt` |
| 3 | AWGame | 1 | 原样 | 0 | `lint_all/AWGame.txt` |
| 4 | AWInventory | 31 | 原样 | 0 | `lint_all/AWInventory.txt` |
| 5 | AWPStuff | 71 | 原样 | 0 | `lint_all/AWPStuff.txt` |
| 6 | AWPStuffToo | 15 | 原样 | 0 | `lint_all/AWPStuffToo.txt` |
| 7 | AWPawns | 72 | 原样 | 0 | `lint_all/AWPawns.txt` |
| 8 | AWShell | 8 | 原样 | 0 | `lint_all/AWShell.txt` |
| 9 | AWWrapGame | 1 | 原样 | 0 | `lint_all/AWWrapGame.txt` |
| 10 | BaseFX | 77 | 原样 | 0 | `lint_all/BaseFX.txt` |
| 11 | BasePeople | 89 | 原样 | 0 | `lint_all/BasePeople.txt` |
| 12 | Core | 7 | 原样 | 0 | `lint_all/Core.txt` |
| 13 | EDStuff | 47 | 已修（第 5 步） | 0 | `lint_fix_all/EDStuff_after.txt` |
| 14 | Editor | 16 | 原样 | 0 | `lint_all/Editor.txt` |
| 15 | Engine | 208 | 已修（第 5 步） | 0 | `lint_fix_all/Engine_after.txt` |
| 16 | FPSGame | 130 | 原样 | 0 | `lint_all/FPSGame.txt` |
| 17 | FX | 193 | 原样 | 0 | `lint_all/FX.txt` |
| 18 | FX2 | 36 | 原样 | 0 | `lint_all/FX2.txt` |
| 19 | Fire | 7 | 原样 | 0 | `lint_all/Fire.txt` |
| 20 | GameTypes | 57 | 已修（第 5 步） | 0 | `lint_fix_all/GameTypes_after.txt` |
| 21 | Inventory | 257 | 原样 | 0 | `lint_all/Inventory.txt` |
| 22 | MoreGame | 66 | 已修（第 5 步） | 0 | `lint_fix_all/MoreGame_after.txt` |
| 23 | MultiBase | 53 | 原样 | 0 | `lint_all/MultiBase.txt` |
| 24 | MultiGame | 61 | 原样 | 0 | `lint_all/MultiGame.txt` |
| 25 | MultiStuff | 36 | 原样 | 0 | `lint_all/MultiStuff.txt` |
| 26 | P2R | 10 | 原样 | 0 | `lint_all/P2R.txt` |
| 27 | People | 34 | 原样 | 0 | `lint_all/People.txt` |
| 28 | Postal2Extras | 16 | 原样 | 0 | `lint_all/Postal2Extras.txt` |
| 29 | Postal2Game | 136 | 已修（第 3 步） | 0 | `lint_rebuild_after.txt` |
| 30 | Postal2Holidays | 50 | 原样 | 0 | `lint_all/Postal2Holidays.txt` |
| 31 | PostalArcade | 21 | 原样 | 0 | `lint_all/PostalArcade.txt` |
| 32 | ReopeningJune2016Scr | 4 | 原样 | 0 | `lint_all/ReopeningJune2016Scr.txt` |
| 33 | Setup | 5 | 原样 | 0 | `lint_all/Setup.txt` |
| 34 | Shell | 158 | 原样 | 0 | `lint_all/Shell.txt` |
| 35 | UBrowser | 63 | 原样 | 0 | `lint_all/UBrowser.txt` |
| 36 | UDebugMenu | 12 | 原样 | 0 | `lint_all/UDebugMenu.txt` |
| 37 | UTBrowser | 64 | 原样 | 0 | `lint_all/UTBrowser.txt` |
| 38 | UTServerAdmin | 4 | 原样 | 0 | `lint_all/UTServerAdmin.txt` |
| 39 | UWeb | 7 | 原样 | 0 | `lint_all/UWeb.txt` |
| 40 | UWindow | 81 | 已修（第 5 步） | 0 | `lint_fix_all/UWindow_after.txt` |
| 41 | UnrealEd | 7 | 原样 | 0 | `lint_all/UnrealEd.txt` |
| 42 | WorkshopSample | 16 | 原样 | 0 | `lint_all/WorkshopSample.txt` |
| | **合计** | **2324** | **35 原样 + 7 已修** | **0** | |

逐包 `.uc` 数与第 4 步 `LINT_ALL_REPORT.md` §2.2 汇总表完全一致（42 包，2324 个 `.uc`）。

---

## 3. 全树联合 lint 实测

运行命令：

```bash
/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi \
  lint --no-config --color never --statistics rebuild \
  > rebuild/lint_tree.txt 2>&1
```

结果（从 `rebuild/lint_tree.txt` 实测）：

- error 总数：**20**（全部为联合跑新增；C025×18、C022×2），逐条定性与路径见 `TREE_LINT_FINDINGS.md`
- warning 总数：**7526**（= 单包跑合计 7253 + 修复副本新增 273，勾稽一致）
- project classes：**2324**（期望值达成）
- 继承项目外类的类数：**5**（`TcpLink`×3、`UdpLink`×2，均为 `IpDrv` 缺源码所致；相比单包跑合计大幅下降）

全树 error 尚未归零；按任务书要求只报告、不改代码。

---

## 4. 非 `.uc` 条目未拷贝清单

以下 21 个包的部分条目未拷入 `rebuild/<包>/Classes/`（均为非 `.uc` 文件），其余包无此类条目：

| 包 | 未拷贝条目 |
|---|---|
| AIPack | `AIPack.upkg`, `vssver.scc` |
| BaseFX | `BaseFX.upkg`, `vssver.scc` |
| BasePeople | `BasePeople.upkg`, `vssver.scc`, `DialogFanatic.uc.simple`, `DialogFemaleAlt.uc.simple`, `DialogFemaleBlack.uc.simple`, `DialogFemaleMex.uc.simple`, `DialogGay.uc.simple`, `DialogMaleAlt.uc.simple`, `DialogMaleBlack.uc.simple`, `DialogMaleMex.uc.simple`, `DialogMikeJ.uc.simple`, `DialogVince.uc.simple` |
| Core | `vssver.scc` |
| Editor | `Editor.upkg`, `vssver.scc` |
| Engine | `Engine.upkg`, `vssver.scc` |
| FPSGame | `FPSGame.upkg`, `vssver.scc` |
| FX | `FX.upkg`, `vssver.scc` |
| Fire | `Fire.upkg`, `vssver.scc` |
| GameTypes | `GameTypes.upkg`, `vssver.scc` |
| Inventory | `Inventory.upkg`, `vssver.scc` |
| MoreGame | `MoreGame.upkg`, `vssver.scc` |
| MultiBase | `MultiBase.upkg`, `vssver.scc` |
| MultiGame | `MultiGame.upkg`, `vssver.scc` |
| MultiStuff | `MultiStuff.upkg`, `vssver.scc` |
| People | `People.upkg`, `vssver.scc` |
| Postal2Game | `Postal2Game.upkg`, `vssver.scc` |
| Setup | `vssver.scc` |
| Shell | `Shell.upkg`, `vssver.scc` |
| UBrowser | `UBrowser.upkg`, `vssver.scc` |
| UDebugMenu | `UDebugMenu.upkg`, `vssver.scc` |
| UTBrowser | `UTBrowser.upkg`, `vssver.scc` |
| UTServerAdmin | `UTServerAdmin.upkg`, `vssver.scc` |
| UWeb | `UWeb.upkg`, `vssver.scc` |
| UWindow | `UWindow.upkg`, `vssver.scc` |
| UnrealEd | `vssver.scc` |
| WorkshopSample | `WorkshopSample.int` |

（已修 7 包的非 `.uc` 条目是在第 3/5 步建副本时按同样规则未拷贝；本步骤无改动。）
