# POSTAL 2 重构试点第 10 步 — UCC 编译试验第三轮（mod 式：只编 Postal2Game，依赖加载原版 .u）报告

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `0c061d1ef394f45eaa196761bc22b2eb0e00221e`  
**编译状态：** **未编译成功**。本步验「UT2004 ucc 能否加载 POSTAL 原版 .u 作为依赖来编译 Postal2Game 单包」——在加载 `Core.u` 时即 ABI 断言崩溃，**未进入编译**。  
**caveat 不变：** ucc-bin 的 native 类是 UT2004 的、不是 POSTAL 的；产出 `.u` 能否被 POSTAL 2 本体加载不在本步范围、未验证。

---

## 0. 开工核验与策略

- `git log -1` = `0c061d1e`，与第 9 步一致；未改 `rebuild/` 源码本体、未改 `ref/`、`game/`、sealed 包；未下载新工具（沿用第 8 步已校验的 UT2004 `v1.0.0-rc.16` ucc-bin，`/tmp/opencode/ut2004_dl/`）。
- 打法：不重编底座；`EditPackages` 只列 `Postal2Game`，依赖（Core/Engine/UWindow/FPSGame/BaseFX/IpDrv 等 40 个包）直接加载原版出货 `.u`——即 mod 编译的常规方式，native 绑定应为 POSTAL 自己的。
- 已知风险（任务书明示、本步所验）：UT2004 ucc 加载 POSTAL `Core.u` 时可能同样 ABI 崩。**结果：确实崩了（见 §2）**。

---

## 1. 步骤 1：隔离环境组装（逐条记录）

新建隔离目录 `/tmp/opencode/rebuild_compile2/`（未复用第 9 步改过的 `rebuild_compile`），全部适配逐条记录在 `rebuild/ucc_trial3_adaptations.txt`：

| # | 项目 | 实测/处置 |
|---:|---|---|
| 1 | 原版 `.u` | 从 `game/POSTAL 2/System/` 拷贝全部 **41 个 `.u`** 到隔离 `System/`（含 `Core.u`、`Engine.u`、`UWindow.u`、`FPSGame.u`、`BaseFX.u`、`IpDrv.u` 等依赖） |
| 2 | 支持文件 | 同目录 34 个非 `.u` 文件（`.ini`/`.int`/`.bmp`/`.png`/`.txt`/`.0`/`.1`/`.so` 等）一并拷贝，清单见 `/tmp/opencode/trial3_copied_files.txt`（39+ 条逐项） |
| 3 | ucc 运行库 | 从 UT2004 Release 拷 `ucc-bin` + 15 个 `.so`（Core.so/Engine.so/IpDrv.so/…）到隔离 `System/`；game 自带的 9 个 POSTAL `.so`（libSDL2*/libopenal/libsteam* 等）保留但未加载 |
| 4 | Postal2Game 源码 | `rebuild/Postal2Game/Classes/` **136 个 `.uc` 原样拷贝**到隔离 `Postal2Game/Classes/`，0 改动 |
| 5 | ini | 从 `rebuild/System/Postal2.ini` 派生：`[Editor.EditorEngine]` 的 `EditPackages` 只留 **1 条** `EditPackages=Postal2Game`；`Paths` 反斜杠→正斜杠（首条 `../System/*.u`，其余保留各资源类型路径） |
| 6 | 强制真编 | 删除隔离 `System/Postal2Game.u`（原版 3,912,023 字节），其余 40 个原版 `.u` 保留作依赖 |
| 7 | 源码适配 | **0 条**（未注释/修改任何 `.uc`，包括 `#exec IMPORT`） |

---

## 2. 步骤 2：编译结果（第 1 轮即卡死）

```bash
cd /tmp/opencode/rebuild_compile2/System
./ucc-bin make -ini=Default.ini
# exit=1
```

原始日志：`rebuild/ucc_trial3_round1.log`（全文）：

```text
Assertion failed: GetPropertiesSize()>=sizeof(UObject) [File:/home/runner/work/UT2004/UT2004/Core/Src/UnClass.cpp] [Line: 1142]

History: UClass::Serialize <- (Class Core.Object) <- LoadObject <- (Class Core.Object 6465==6465/69714 6389 77) <- ULinkerLoad::Preload <- PreLoadObjects <- UObject::EndLoad <- UObject::StaticLoadObject <- (Core.Class Core.Object NULL) <- UEngine::Init <- UEditorEngine::InitEditor <- UMakeCommandlet::Main

Exiting due to error
```

### 2.1 结果摘要

| 指标 | 实测 |
|---|---|
| 退出码 | 1 |
| 是否产出新 `Postal2Game.u` | **否**（隔离 `System/Postal2Game.u` 不存在） |
| 新 `.u` 大小（与原版 3,912,023 bytes 对照） | 无产出，无法对照 |
| 报错总数 | **1**（ucc 断言崩溃，未给出 error 计数行） |
| 发生阶段 | `UEngine::Init` → `UObject::StaticLoadObject` → 加载 `Core.Object`（来自 POSTAL `Core.u`），**尚未进入 UMakeCommandlet 的源码编译** |
| 迭代轮数 | **1 / 3**（根因为不可绕过的 ABI 断言，第 2/3 轮无意义，按任务书停下报告） |

### 2.2 报错三类定性

| 类别 | 条数 | 说明 |
|---|---:|---|
| ① native/版本差异（ABI） | **1** | `Assertion failed: GetPropertiesSize()>=sizeof(UObject) [UnClass.cpp:1142]`，加载 POSTAL `Core.u` 中的 `Core.Object` 类时，其属性大小小于 UT2004 native `UObject` 结构；UT2004 ucc 的 `UObject` 是 UT2004 版，POSTAL Core.u 是同代但布局不同的版本。这正是任务书「已知风险」所述情形，源码层无法适配（且本步没有编译 POSTAL Core 源码，是加载二进制 .u 时崩的） |
| ② 真源码问题 | **0** | 无（未进入任何源码解析/编译阶段） |
| ③ 工具/资源问题 | **0** | 无（环境组装完整，ucc 验活通过；崩溃在 native ABI，不是资源缺失） |

**②类真源码问题清单：空。**

### 2.3 代表例原文

见 §2 日志全文（唯一 1 条）。

---

## 3. 步骤 3：不执行（未编出 .u）

本步未产出新 `Postal2Game.u`，因此：
- **未执行** usagi pkg 类数/类名集合 diff/GameState 与 LambController defaults 抽查；
- 未进游戏加载测试。

---

## 4. 交付与边界

- 报告：`rebuild/UCC_TRIAL3_REPORT.md`
- 每轮日志：`rebuild/ucc_trial3_round1.log`
- 适配明细：`rebuild/ucc_trial3_adaptations.txt`（环境组装 7 项、源码适配 0 条）
- 只改隔离副本 `/tmp/opencode/rebuild_compile2/`，`rebuild/` 源码本体 0 改动；`game/`、`ref/`、sealed 包未改；未下载新工具。
- **产出 `.u` 可加载性未验证**：本步无产出；即便产出，该 ucc 的 native 类是 UT2004 的、不是 POSTAL 的，`.u` 能否被 POSTAL 2 本体加载不在本步范围、未验证。**编译状态：未编译成功**。
