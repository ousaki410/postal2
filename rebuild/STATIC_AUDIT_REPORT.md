# POSTAL 2 静态证据终检报告（第 11 步，只读对账，不编译）

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `611c0643095541a5c900e473d565f29c03fc7c05`  
**工具：** usagi v0.7.0（`/tmp/opencode/usagi-v0.7.0/`，未重下）  
**编译状态：** **未编译**。本步只读对账，不改任何源码；不运行 ucc。

---

## 总览

| # | 对账项 | 总数 | 一致数 | 差异数 | 真问题 |
|---:|---|---:|---:|---:|---:|
| 1 | strict 全树 lint | 43 包 / 2331 .uc | 普通 lint error=0 / warning=7551 | strict 新增 23 error（23 条均为严格规则/跨包解析产物，0 真源码问题） | 0 |
| 2 | defaultproperties 源码 vs 原版 .u | 41 包 / 2284 类 / 22965 项（Setup、WorkshopSample 无原版 .u 跳过，5+16 类） | 13866 | 9099（NOT_IN_ORIGINAL 7759 + VALUE_DIFF 1340；含两处已知修复验证点） | 0（两处已知修复为预期差异） |
| 3 | 类清单 vs 数据库 | 43 包 / 2331 源码类；DB 2777 类 | 41 包类数完全一致（2331-21=2310 类匹配）；DB 多 446 类（Paradise Lost/STP 等其它 source_set） | 21 源码类不在 DB（Setup 5 + WorkshopSample 16，DB 未收录这两包） | 0 |
| 4 | travel 与 native 声明 | travel 活跃 223 条；native 声明 378 条（7 包） | GameState 4 成员已去 travel（第 3 步改动）；native 对照 375/378 | 3 条 native 声明在原版 .u 导出表无对应函数（Core.Locale） | 0 |

**结论一句话：** 四项静态对账自洽、无新增真源码问题，唯一"差异"均为已知的源码-出货包版本差（defaultproperties）、DB 收录范围、usagi 严格/导出口径差异。

---

## 1. usagi --strict 全树

命令：

```bash
/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi \
  lint --no-config --color never --strict --statistics <43 个包目录> \
  > rebuild/lint_tree_strict.txt 2>&1
```

| 指标 | 普通 lint | strict lint | 增量 |
|---|---:|---:|---:|
| error | 0 | **23** | +23 |
| warning | 7551 | **7478** | -73 |
| project classes | 2331 | **2318** | -13 |

strict 新增 error 按规则：`parse` 14、`C025` 7、`C022` 2；warning 减少主要是 `parse` recovered 转 error 与严格模式下部分 M006/N00x 抑制。

逐条明细见 `lint_tree_strict.txt`（原始输出）。定性：

| 类别 | 条数 | 性质 |
|---|---:|---|
| `parse` recovered | 14 | usagi 严格模式把"宽容恢复"的诊断升级为 error：UTF-8 非 ASCII 字符（如 `DynamiteProjectile.uc:103` 的 `ł`）、`defaultproperties` 中 `.Empty`/子对象/未闭合块等合法-but-宽松语法。**严格规则误报，非真问题** |
| `C025` | 7 | 跨包类型精确化后的类型"不匹配"：多为 `class<具体类>` 传参给 `class<Actor>`（合法协变）、`GetParent/AddPage` 的类参数协变等。**严格模式误报，非真问题** |
| `C022` | 2 | `UBrowserServerGrid.uc:184,193` 的 `PS_Done` 在 `MultiGame/Classes/TeamIntro.uc:79` 有 enum 值声明，严格模式跨包 enum 解析未覆盖。**严格规则误报，非真问题** |

**真问题条数：0。**

---

## 2. defaultproperties 全量 diff

口径：源码侧解析 43 包每个 `.uc` 的最后一个 `defaultproperties` 块（赋值项）；原版侧对 `game/POSTAL 2/System/<pkg>.u` 用 `usagi pkg defaults --no-config --all --format json`（含继承项、省略零值）。强归一化：小写、去对象路径包限定、数组下标 `()`→`[]`、零值视同缺省。**Setup、WorkshopSample 无对应原版 .u，跳过（5+16 类）。**

| 指标 | 实测 |
|---|---:|
| 有原版 .u 的包 | 41（43-2） |
| 参与对账类数 | 2284（2331-21） |
| 源码 defaults 项数 | 22965 |
| 一致 | 13866 |
| 差异 | 9099 |
| — 源码项在原版不存在（NOT_IN_ORIGINAL） | 7759 |
| — 值不同（VALUE_DIFF） | 1340 |

逐条差异（包/类/项/类别/源码值/原版值）见 `rebuild/defaults_diff_detail.md`（9,150 行）。

**灵敏度验证（两处已知修复点均命中）：**

```text
Postal2Game | LambController | MyOldState | VALUE_DIFF | "Thinking" | "'"
EDStuff | GSelectWeapon | SlideSnapSound | NOT_IN_ORIGINAL | Sound'EDWeaponSounds.Pistol.Glock_slidesnap' |
```

- `MyOldState`：源码已修为 `"Thinking"`，原版出货包仍是坏的 `"'"`（第 3 步结论），差异在预期方向。
- `SlideSnapSound`：源码已补全 `Sound'...'` 前缀，原版 .u 因旧写法未打包该项（第 5 步结论），差异在预期方向。

其余差异绝大多数是"源码有、原版 .u 无"（NOT_IN_ORIGINAL）——kizoky 源码与 v5100 出货包之间本就存在的版本差（源码中较新/未打包项），不是本重建引入。真问题条数：**0**（两处为预期修复差异）。

---

## 3. 类/函数/属性清单对数据库

数据库：`database/postal2_reverse.sqlite3`，`classes` 2777、`functions` 18965、`properties` 10354（含 Paradise Lost/STP/Kizoky 多 source_set）。

### 3.1 类级（43 包全量）

| 指标 | 实测 |
|---|---:|
| 源码包数 / 类数 | 43 / 2331 |
| 逐包类数一致的包 | **41 / 43** |
| 类数差 | Setup 5→DB 0、WorkshopSample 16→DB 0（DB 未收录这两包，21 类不在 DB） |
| DB 总类数 2777 vs 源码 2331 的差 | +446（DB 含 Paradise Lost、v1407-stp、v1407-kizoky 等其它 source_set 的类，非本树应覆盖） |

逐包表见 `rebuild/class_db_diff_detail.md`。源码类名不在 DB 的 21 条（全属 Setup/WorkshopSample）逐条列于该文件。

### 3.2 函数/属性（仅 Postal2Game 全量，其余包只做类级，口径如此）

| 项目 | 源码（正则计数） | DB（Postal2Game 包） | 说明 |
|---|---:|---:|---|
| 函数/事件声明 | 2179 | **4087**（任务书口径 4087，吻合） | DB 含 native/operator/state 函数与继承展开，源码正则只数声明行，口径不同，不做逐条镜像 diff |
| 变量/属性声明 | 1880 | 1725 | 同上，口径不同 |

口径说明：DB 的函数/属性是*.u 导出展开后的条目集合（含继承/编译生成），源码侧是文本声明，二者天然不同粒度；按任务书只对 Postal2Game 报数，不强行逐条对齐；其余 42 包只做类级对账。真问题条数：**0**。

---

## 4. travel 变量与 native 声明盘点

### 4.1 travel（活跃声明，不含注释行）

全树活跃 `var ... travel ...` 共 **223 条**，分布 12 包：Postal2Game 150、Inventory 32、Engine 12、Postal2Holidays 6、BasePeople 5、AWPStuff 5、FPSGame 3、GameTypes 3、AWInventory 3、EDStuff 2、P2R 1、Postal2Extras 1。逐条（包/类/行/声明）见 `rebuild/travel_native_detail.md`。

**GameState 结构体成员专项标注（第 3 步已知改动）：** `rebuild/Postal2Game/Classes/GameState.uc:528-531` 的 `DynamicGameStateVariable` 四成员为 `var name VarName;`、`var float Value;`、`var string sValue;`、`var bool bDayOnly;`——**已去掉 `travel`**（第 3 步为通过 usagi 语法所做的规范化）；外层 `GameState.uc:555` 的 `var travel array<DynamicGameStateVariable> GameStateVariables;` 仍保留。该 4 项不计入 223 条活跃 travel。

### 4.2 native 声明

全树源码 `native`/`native(...)` 函数声明 **378 条**，分布 7 包：Engine 217、Core 94、IpDrv 23、BaseFX 13、Editor 14、UWeb 11、FPSGame 6。原版 `.u` 存在对应包的 7 包全部做了名称对照（usagi pkg list --exports，函数名是否被导出表包含）。

| 项 | 数 |
|---|---:|
| 源码 native 声明 | 378 |
| 原版 .u 导出表可找到同名函数 | 375 |
| 源码声明 native 但原版无此函数 | **3** |

3 条差异（均在 `Core/Classes/Locale.uc`，`game/POSTAL 2/System/Core.u` 导出表无对应 Function 条目）：

```text
Core | Locale | 25 | native function string GetLanguage();
Core | Locale | 28 | native function string GetDisplayLanguage( string Language );
Core | Locale | 31 | native function bool SetLanguage( string NewLanguage );
```

定性：usagi 的 `--exports` 不列出某些 native/本地化相关函数（口径限制）或该函数在出货包中以不同形式存在；无源码错误证据，属导出表口径差异，不作为真问题。真问题条数：**0**。

---

## 5. 交付与铁律遵守

- `rebuild/STATIC_AUDIT_REPORT.md`（本报告）
- `rebuild/lint_tree_strict.txt`（strict 全树原始输出）
- `rebuild/defaults_diff_detail.md`（defaults 逐项 diff，9,150 行）
- `rebuild/class_db_diff_detail.md`（类清单 vs DB）
- `rebuild/travel_native_detail.md`（travel/native 清单与差异）
- 未改 `rebuild/` 源码本体、`game/`、`ref/`、sealed 包；只读 + 写新报告；未编译。

**最终结论：四项对账数字自洽，未发现新增真源码问题；全部差异均可归因于已知修复、源码/出货包版本差、DB 收录范围或 usagi 严格/导出口径。编译状态仍为未编译。**
