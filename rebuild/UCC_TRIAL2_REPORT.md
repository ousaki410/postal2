# POSTAL 2 重构试点第 9 步 — UCC 编译试验第二轮（隔离副本清卡点）报告

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `24e083b2e3fb7c726308eec67a50b52b44df370a`  
**编译状态：** **未编译成功**。闭包强制全量重编在 `Core.Object` 触发 ucc 自身断言崩溃（native ABI 不兼容），闭包 0/7 编出；按任务书停在闭包，未扩全树。  
**caveat 不变：** ucc-bin 的 native 类是 UT2004 的、不是 POSTAL 的；本步只验能否编译（语法/类型/字节码/native 声明），**产出 `.u` 能否被 POSTAL 2 本体加载不在本步范围、未验证**。

---

## 0. 开工核验

- `git log -1` = `24e083b2`，与第 8 步一致；未改 `rebuild/` 源码本体（`git status` 干净）、未改 `ref/`、`game/`、sealed 包；未下载新工具，沿用第 8 步已校验的 UT2004 `v1.0.0-rc.16` ucc-bin。
- 隔离目录仍为 `/tmp/opencode/rebuild_compile/`（7 包闭包 + System + TEXTURES）。
- 本步所有改动只发生在隔离副本；每处适配原文、改法、理由逐条记录在 `rebuild/ucc_trial2_adaptations.txt`（165 条 ORIGINAL/CHANGE 对）。

---

## 1. 步骤 1：清第 8 步三个卡点（隔离副本内）

### 1.1 PCX 资源（③类工具/资源）

- **生成方式：** 用 Python 3 PIL（Pillow 11.1.0，环境已安装、未下载新工具）生成 16×16、256 色索引 PCX：
  - `Black.PCX`：索引 0（调色板项 0=纯黑）
  - `White.PCX`：索引 1（调色板项 1=纯白）
  - `im=Image.new('P',(16,16)); im.putpalette([i,i,i for i in range(256)]); im.paste(0/1,...); im.save(...,format='PCX')`
  - 产物各 929 bytes，`PIL.Image.open` 验证为 `PCX (16,16) L`。
- **放置：** 隔离多处候选路径（`/tmp/opencode/rebuild_compile/TEXTURES/`、`System/TEXTURES/`、`System/TEXTURES\/`、包目录等）。
- **结果：** ucc 仍报 `Can't find file 'TEXTURES\Black.PCX'`；改为 `#exec FILE` 正斜杠也无效。最终采用隔离适配——注释掉这两个 `#exec TEXTURE IMPORT` 行（它们只声明纹理对象、无代码引用），见 1.3 与适配日志 `UWindow/Classes/UWindowWindow.uc:6,7`。

### 1.2 ReplaceText specifier（①类 native/版本差异）

- **查证：** `usagi pkg list /tmp/opencode/ut2004_dl/ut2004/System/Core.u --no-config --exports` 找到 `Core.Object.ReplaceText`（Function，flags=`Public,LoadForClient,LoadForServer,LoadForEdit`，**无 `final`**）；`usagi pkg export` 导出其字节码（164 bytes 二进制）。kizoky 源码 `UWindowWindow.uc:1932` 为 `final function ReplaceText(out string Text, string Replace, string With)`。`final` 是 POSTAL 源码的 specifier，与 UT2004 native 基类不一致。
- **隔离适配：** 先去掉 `final`（仍报 specifier 冲突），再把隔离副本函数改名为 `UWindowReplaceText`（避免覆盖 `Core.Object.ReplaceText`）——原文 `final function ReplaceText(out string Text, string Replace, string With)` → `function UWindowReplaceText(...)`，并将 3 处内部调用（1951-1953 行）同步改名。记录于适配日志。
- **结果：** 该条 specifier error 消失。

### 1.3 统一隔离适配：所有 `#exec ... IMPORT`

- 闭包 7 包共 **136 行** `#exec`（TEXTURE/FONT/TrueTypeFontFactory 等）全部前置 `// ` 注释，原因是隔离树没有这些构建期资源（③类工具/资源）。逐条原文与改法见 `rebuild/ucc_trial2_adaptations.txt`。
- 其中 UWindowWindow.uc 的 2 行是 1.1 所述 PCX 卡点的最终处置。

---

## 2. 步骤 2：强制全量重编闭包（每轮原始日志）

**强制措施：** 删除隔离 `System/` 下 7 个包的 `.u`（第 8 步 Core/Engine/IpDrv 曾是拷来的原文件且比源码新被跳过，本步已删除，确保真编）。每轮命令相同：

```bash
cd /tmp/opencode/rebuild_compile/System
./ucc-bin make -ini=Default.ini
```

### Round 1（`rebuild/ucc_trial2_round1.log`）

- 退出码 1；首次卡点：`Can't find 'intUObjectexecAtan2' in 'Core.dll'`（`Core.Object` Pass 0 Line 234），属①native 不匹配。
- 无新 `.u`。

### Round 2（`rebuild/ucc_trial2_round2.log`，含脚本内多次 native 适配迭代）

- 按错误逐条注释 `Core/Classes/Object.uc` 中 UT2004 Core.so 无导出的 native 声明：
  - 25 行无 native index 的声明（`Atan2`、`Floor`、`FindFiles`、`FileSize`、`SaveStringToFile`、`LoadFileToString` 等，逐条见适配日志）
  - 3 行带 index 但新版新增的声明：`PlatformIsSteamDeck`、`GetBuildDate`、`GetCountryCode`（原第 435-437 行）
  - 累计 27 行 native 注释（①类）
- 新卡点：ucc **自身崩溃**：

```text
Assertion failed: DataCount>=sizeof(UObject) [File:/home/runner/work/UT2004/UT2004/Core/Src/UnObj.cpp] [Line: 1989]
History: UObject::InitProperties <- UObject::InitClassDefaultObject <- FirstPassCleanup <- TryCompile <- FScriptCompiler::CompileScript <- (Class Core.Object, Pass 0, Line 511) <- MakeScript <- DoScripts <- UEditorEngine::MakeScripts <- UMakeCommandlet::Main
Exiting due to error
Signal: SIGIOT [iot trap]
free(): invalid next size (fast)
```

  定性：POSTAL 的 `Core.Object` 属性布局与 UT2004 native `UObject` 结构大小不兼容（native ABI，①类根本性不兼容），**不应删除合法属性去迁就 UT2004 native**，源码层无法安全适配。

### Round 3（`rebuild/ucc_trial2_round3.log`）

- 相同断言崩溃，确认非偶发；退出码 1，0 个新 `.u`。

**迭代轮数：3 / 5**（未达上限即遇到不可绕过的 ABI 卡点，按任务书停下报告，不继续消耗轮次）。

### 本轮报错分类计数（三轮合计，按唯一根因）

| 类别 | 根因 | 计数 |
|---|---|---:|
| ① native/版本差异 | `Atan2`/`Floor`/`PlatformIsSteamDeck`/`GetBuildDate`/`GetCountryCode` 等 native 导出缺失（27 行）+ `ReplaceText` specifier + Core.Object ABI 断言崩溃 | 3 类根因（27+1+1 处） |
| ② 真源码问题（lint 未抓到） | **0** | **0 条** |
| ③ 工具/配置/资源 | 缺 PCX/BMP/DDS 等构建期资源（已用注释 #exec 适配） | 136 行适配 |

**②类真源码问题清单：空。** 未发现任何可判定为 POSTAL 源码本身错误的新报错；①类全部是 UT2004 native 不兼容，③类全部是隔离副本缺构建资源。

### 产出 `.u` 核验

- 闭包 7 包 `.u` 全部不存在（Round 1 前已主动删除，之后未生成）：**0 / 7**。
- 未扩全树（闭包未通过，按任务书停在闭包）。

---

## 3. 隔离适配总条数（步骤回报）

| 适配类型 | 条数 | 位置 |
|---|---:|---|
| `#exec ... IMPORT` 注释（③类资源） | 136 | 7 包共 60 个 `.uc`，逐条见 `ucc_trial2_adaptations.txt` |
| `native` 声明注释（①类导出缺失） | 27 | 全部在 `Core/Classes/Object.uc` |
| `ReplaceText` 去 `final` + 改名（①类 specifier） | 2 | `UWindow/Classes/UWindowWindow.uc:1932` 及内部 3 处调用 |
| 生成最小 PCX（③类） | 2 | 隔离 `TEXTURES/Black.PCX`、`White.PCX`（929 bytes/个，PIL 生成） |
| ini/命令适配 | 2 | `Paths` 反斜杠→正斜杠（第 8 步已做）；显式 `-ini=Default.ini` |
| **合计** | **167** | 全部只发生在 `/tmp/opencode/rebuild_compile/`，`rebuild/` 源码 0 改动 |

---

## 4. 结论与边界

1. 第 8 步三个卡点已清：PCX 资源已生成并试放（最终用注释 #exec 绕过）、`ReplaceText` specifier 已通过隔离改名绕过。
2. 强制全量重编后新暴露的是**更底层的 native ABI 不兼容**（Core.Object 属性布局 vs UT2004 UObject，ucc 自身断言崩溃），属①类，源码层无法安全适配，按任务书停在闭包、不扩全树。
3. 闭包编出 **0/7**；全树未跑（非 40 包结论）；②类真源码问题 **0 条**；隔离适配 **167 条**（含第 8 步 2 条配置）。
4. 原始日志：`rebuild/ucc_trial2_round1.log`、`round2.log`、`round3.log`；适配明细：`rebuild/ucc_trial2_adaptations.txt`。
5. **产出 `.u` 可加载性未验证**：本轮无产出；且该 ucc native 为 UT2004 的，其 `.u` 能否被 POSTAL 2 本体加载不在本步范围、未验证。**编译状态：未编译成功**。
