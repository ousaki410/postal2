# POSTAL 2 重构试点第 7 步 — 全树 lint error 收口报告

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `4ce209facdfc9f0a75f9441a9c209edabe469645`（Assemble full 42-package rebuild tree with config and manifest）  
**分支：** `rebuild/postal2game-pilot`  
**工具：** DarklightGames/usagi `v0.7.0`（沿用已校验二进制，未下载新工具）  
**编译状态：** **未编译**。本报告只记录 usagi lint 静态复验与源码副本改动；`error=0` 不代表真实 `ucc`/`make`/`PostED` 编译通过。

---

## 0. 开工核验

```text
$ git log -1 --format='%H %s'
4ce209facdfc9f0a75f9441a9c209edabe469645 Assemble full 42-package rebuild tree with config and manifest
```

- 底座：第 6 步 42 包编译树（2324 个 `.uc`），全树联合 lint 新增 20 条 error（见 `TREE_LINT_FINDINGS.md`）。
- 铁律遵守：未改 `ref/`、`game/`、sealed 包；只改 `rebuild/` 副本；`IpDrv` 从 STP 原样拷贝并 `diff -rq` 验证。

---

## 1. 补 IpDrv 源码（步骤 1）

### 1.1 拷贝与验证

从 `ref/v1407-stp/IpDrv/Classes/` 原样拷贝 **7 个 `.uc`** 到 `rebuild/IpDrv/Classes/`：

```text
ClientBeaconReceiver.uc
InternetLink.uc
TcpLink.uc
UdpBeacon.uc
UdpLink.uc
UdpServerQuery.uc
UdpServerUplink.uc
```

验证结果：

```text
$ diff -rq ref/v1407-stp/IpDrv/Classes rebuild/IpDrv/Classes
DIFF_IDENTICAL（无差异）
```

7 个文件 SHA-256 逐一比对均 `OK`。未拷贝非 `.uc` 条目（该目录无此类条目）。

### 1.2 版本风险

`ref/v1407-stp/` 是 **STP 1407 版**，`game/POSTAL 2/System/IpDrv.u` 是 **v5100 出货包**，两者可能有差异；本步只为补齐 `TcpLink`/`UdpLink`/`InternetLink` 等类定义链，未据此认定与 v5100 二进制行为一致。`rebuild/README.md` 风险清单已补此条（§5.5）。

### 1.3 补 IpDrv 后的复跑效果

补 IpDrv 后（尚未修 GameTypes/WorkshopSample 3 条）全树联合 lint（原始输出保存为 `rebuild/lint_tree_before.txt`：

- UBrowser 的 **17 条 C025 全部消失**
- 继承项目外类的类数：**5 → 0**（原为 `TcpLink`×3、`UdpLink`×2）
- project classes：**2324 → 2331**（+7 IpDrv）
- warning：7526 → 7551（+25，全部来自 IpDrv 自身，无明显类型聚集）
- error：20 → **3**（剩 GameTypes C025×1、WorkshopSample C022×2）
- IpDrv 自身未引入任何新 error（逐条核对 error 清单无 `rebuild/IpDrv/` 路径）

---

## 2. 剩余 3 条逐条定性与修复（步骤 2、3）

### [1] GameTypes `GameSinglePlayerDemo.uc:153` C025 — usagi 误报，ignore 抑制

- **原始诊断：** `error[C025]: argument LevelName of Goto is a string, not a name [type-mismatch]`
- **原文：** state `Running` 的 `Begin:` 标签后 `Goto('Begin');`
- **定性：** usagi 语义误报。`GameSinglePlayerDemo extends P2GameInfoSingle`（`rebuild/GameTypes/Classes/GameSinglePlayerDemo.uc:11`），built-in state-label jump `Goto('Begin')` 被跨包解析到 `exec function Goto(String LevelName)`。与第 3 步 `P2GameInfoSingle.uc` 两处 C025 完全相同（见 `ERROR_FIX_REPORT.md` 第 [6]/[7] 条）；官方 STP 同名类 `ref/v1407-stp/GameTypes/Classes/GameSinglePlayerDemo.uc:153` 也有相同 `Goto('Begin');`。单包 lint 时父类不在项目内故未触发，联合跑才暴露。
- **改法与依据：** 同第 3 步处理，保留合法 state 跳转，在其上方加说明注释 + `// usagi: ignore[C025]` 精确抑制；不改名、不改字符串、不动函数。
- **修改后原文：**

```uc
Begin:
	Sleep(REVIVE_CHECK_TIME);
	CheckToRevivePawns();
//	CheckDisplayTime();
	// Built-in state-label jump; upstream exec Goto(String) causes a C025 false positive (see ERROR_FIX_REPORT.md).
	// usagi: ignore[C025]
	Goto('Begin');
}
```

### [2][3] WorkshopSample `SamplePlayerMod.uc:191,219` C022 — 真错误，按证据改为 `MyHeadSkins[1]`

- **原始诊断：** `error[C022]: MyHeadSkin isn't declared in SamplePlayerMod or any class it extends [undeclared-name]`（2 条）
- **原文：**

```uc
191: class'Inventory.DudeClothesInv'.default.HeadSkin = MyHeadSkin;
219: class'Inventory.CopClothesInv'.default.HeadSkin = MyHeadSkin;	// Same as default, add new variable if needed
```

- **定性：真错误（拼写/变量名错误）。** 证据链：
  - `SamplePlayerMod` 声明的变量是数组 **`MyHeadSkins`**（第 18 行 `var array<Texture> MyHeadSkins;`），以及单独的 `MyHeadMesh`（第 17 行）、`MyInjuriedHeadSkin`（第 19 行）。**不存在**单数 `MyHeadSkin`（全仓库 `grep` 无任何 `var ... MyHeadSkin` 声明）。
  - 同类用法第 145 行：`AWPostalDude(Other).PreInjuryHeadSkin = MyHeadSkins[1];`——说明 `MyHeadSkins[1]` 是“未受伤的头部皮肤”；第 153/154 行 `Skins[0]/[1] = MyHeadSkins[0]/[1]`，`MyHeadSkins[0]` 是「glitched hair skin fix」用的透明贴图（`defaultproperties` 第 251 行 `Texture'AW_Characters.Special.Alphatex'`），不是正常头部皮肤。
  - 被赋值属性 `HeadSkin` 是单个 `Texture`：`rebuild/Inventory/Classes/ClothesInv.uc:18` `var Texture HeadSkin; // Skin for HeadMesh`；`DudeClothesInv`/`CopClothesInv` 均继承 `ClothesInv`（各自第 13 行）。
  - 191/219 两处赋值意图是把 Dude/Cop 的默认 `HeadSkin` 设为自定义 mod 的头部皮肤；与第 145 行 `PreInjuryHeadSkin = MyHeadSkins[1]` 语义一致，因此正确写法是 `MyHeadSkins[1]`。
  - 该包无 STP 1407 同名类、无 decompiled 函数证据（WorkshopSample 是 Steam workshop 示例包），故以本文件内部一致的声明/用途与属性类型作为定性依据，不臆造其他写法。
- **改法与依据：** 两处 `MyHeadSkin` → `MyHeadSkins[1]`（取数组元素为 `Texture`，匹配 `HeadSkin` 类型，且与第 145 行同语义）。同时检查隐藏复发点：全文件 `MyHeadSkin` 出现仅此 2 处，均已处理；`MyGimpHeadSkin`（第 31 行）是另一个合法变量、用于 Gimp 服装（第 210 行），保持不变。
- **修改后原文：**

```uc
191: class'Inventory.DudeClothesInv'.default.HeadSkin = MyHeadSkins[1];
219: class'Inventory.CopClothesInv'.default.HeadSkin = MyHeadSkins[1];	// Same as default, add new variable if needed
```

---

## 3. 最终全树复验（步骤 4）

运行命令（43 个包目录一次性传入）：

```bash
/tmp/opencode/usagi-v0.7.0/usagi-v0.7.0-x86_64-unknown-linux-gnu/usagi \
  lint --no-config --color never --statistics <43 个 rebuild/<包> 目录> \
  > rebuild/lint_tree.txt 2>&1
```

| 指标 | 第 6 步（42 包，修复前） | 补 IpDrv 后（3 error 态） | 最终（43 包） |
|---|---:|---:|---:|
| error | 20 | 3 | **0** |
| warning | 7526 | 7551 | **7551** |
| project classes | 2324 | 2331 | **2331** |
| 继承项目外类的类数 | 5 | 0 | **0** |
| 包数 | 42 | 43 | 43 |
| `.uc` 数 | 2324 | 2331 | 2331 |

- 最终 3 条 error 精确消失，`warning` 按 code 逐项对比 **无任何增减**（最终 7551 = 3-error 态 7551），未因修改引入新 warning；`warning` 增加 25 全部来自新增的 IpDrv 7 个文件。
- 最终 error 清单为空（`grep -c '^error\[' rebuild/lint_tree.txt` = 0）。
- 原始输出：
  - `rebuild/lint_tree_before.txt`：补 IpDrv 后、3 条修复前的全树 lint（3 error / 7551 warning / 2331 classes）
  - `rebuild/lint_tree.txt`：最终全树 lint（0 error / 7551 warning / 2331 classes）
- 清单更新：`rebuild/MANIFEST.md`（43 包、2331 `.uc`、IpDrv 行、error 全 0）；`rebuild/README.md`（IpDrv 来源 STP 1407 与版本风险、EditPackages 40 条现全部有源码、风险清单更新）。

### 3.1 改动文件清单（仅 rebuild/ 副本）

| 文件 | 改动 |
|---|---|
| `rebuild/IpDrv/Classes/ClientBeaconReceiver.uc` 等 7 个 `.uc` | 新增，从 STP 1407 原样拷贝，`diff -rq` 一致 |
| `rebuild/GameTypes/Classes/GameSinglePlayerDemo.uc` | 第 153 行上方加 2 行注释（说明 + `usagi: ignore[C025]`） |
| `rebuild/WorkshopSample/Classes/SamplePlayerMod.uc` | 第 191、219 行 `MyHeadSkin` → `MyHeadSkins[1]` |

未改 `ref/`、`game/`、sealed 包、已有 7 个修复副本中的任何其他 `.uc`。

---

## 4. 编译状态声明

**未编译。** 全树 43 包 usagi lint `error=0`、project classes=2331、外部继承=0，仅为静态检查结果，不代表真实 `ucc`/`make`/`PostED` 编译通过；未运行任何编译/构建流程。STP 1407 版 IpDrv 与 v5100 包可能存在差异，需待 ucc 到位后实测。
