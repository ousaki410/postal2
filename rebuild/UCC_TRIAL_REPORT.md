# POSTAL 2 重构试点第 8 步 — UT2004 ucc-bin 真编译试验报告

**日期：** 2026-12-16  
**实际工程根：** `/home/ou/Projects/postal_rebuilt`  
**基线 HEAD：** `9f407916629a6f6e83f4e6b19d7810d3a9ce5a3f`  
**编译状态：** **未编译成功**。本步只做 ucc 编译试验；闭包第一轮即在 UWindow 中止（3 error），未扩全树，未生成任何新 `.u`。

> **重要 caveat：** 本步用的 `ucc-bin` 来自 UT2004 现代化移植（UE2.5 build 3369），其 **native 类是 UT2004 的、不是 POSTAL 的**。本步只验「这种原生 Linux ucc 能不能编译这套源码」（语法/类型/字节码生成/native 声明），**产出的 `.u` 能否被 POSTAL 2 本体加载完全不在本步范围，未验证**。

---

## 0. 开工核验

```text
$ git log -1 --format='%H %s'
9f407916629a6f6e83f4e6b19d7810d3a9ce5a3f Close remaining tree-wide lint errors via IpDrv sources and targeted fixes
```

- 隔离目录：`/tmp/opencode/rebuild_compile/`（不在仓库内）；只从 `rebuild/` 43 包中挑闭包 7 包拷入，**未改 `rebuild/` 源码本体**，`git status` 干净。
- 未改 `ref/`、`game/`、sealed 包；未下载 UT2004 游戏内容（3.8GB 包未取），只取官方 Release 的 linux64 ucc 工具包。

---

## 1. ucc-bin 下载、验活与版本

| 项目 | 值 |
|---|---|
| 来源仓库 | `https://github.com/K-Adam/UT2004`（UT2004 现代化移植，UE2.5 build 3369） |
| Release 页面 | `https://github.com/K-Adam/UT2004/releases` |
| 选用版本 | `v1.0.0-rc.16`（该仓库最新发布，2026-12-15，prerelease） |
| 下载 URL | `https://github.com/K-Adam/UT2004/releases/download/v1.0.0-rc.16/UT2004-v1.0.0-rc.16-linux64.tar.gz` |
| 文件大小 | **51,109,210 bytes** |
| 发布方校验和 | `SHA256SUMS`: `9ee2101d31ef255f4d6c7a178c0152efa33e2edc35cafa3b0b860223ecdacf94` |
| 本地 `sha256sum` 实测 | `9ee2101d31ef255f4d6c7a178c0152efa33e2edc35cafa3b0b860223ecdacf94`（`sha256sum -c` 通过） |
| 解压后 `ucc-bin` | `/tmp/opencode/ut2004_dl/ut2004/System/ucc-bin`（120,216 bytes，ELF x86-64，动态链接，无缺库） |
| 构建标识 | README：`An unofficial... port of Unreal Tournament 2004 (build 3369)...`，`ucc help` 亦列出 `ucc make` |

### 1.1 验活原始输出

```text
$ cd /tmp/opencode/ut2004_dl/ut2004/System && ./ucc-bin
=======================================
ucc.exe: UnrealOS execution environment
Copyright 2001 Epic Games Inc
=======================================

Use "ucc help" for help
exit=0
```

```text
$ ./ucc-bin help
...
   ucc make                  Rebuild UnrealScript packages
...
```

无缺库，不需补系统包；未安装任何系统包。

---

## 2. 编译配置与隔离副本适配（逐条记录）

| # | 适配项 | 位置 | 原因与处置 |
|---:|---|---|---|
| 1 | 拷贝闭包 7 包 | `/tmp/opencode/rebuild_compile/{Core,Engine,IpDrv,UWindow,FPSGame,BaseFX,Postal2Game}/Classes` | 从 `rebuild/<包>` 原样 `cp -a`，共 646 个 `.uc` |
| 2 | `System/Default.ini` 只列 7 条 EditPackages | `/tmp/opencode/rebuild_compile/System/Default.ini` | 从 `rebuild/System/Postal2.ini` 派生，仅保留 7 条；顺序按依赖：`Core → Engine → IpDrv → UWindow → FPSGame → BaseFX → Postal2Game`。与主配置原序核对：主序 Core/Engine/…/IpDrv/…/UWindow/…/FPSGame/BaseFX/Postal2Game，相对次序完全一致（只是移除了中间不编的包） |
| 3 | `Paths=..\System\*.u` → `Paths=../System/*.u` | 同上 ini 第 48 行 | Windows 反斜杠在 Linux 下无法定位 `.u`；改成正斜杠（这是工具/平台适配，非源码改动） |
| 4 | 拷贝 Release 自带 `.so`、`.u`、本地化支持文件（共 1000+ 个）到隔离 `System/` | `/tmp/opencode/rebuild_compile/System/` | ucc 需要 UT2004 的 native `.so`/`.u` 与 `.int/.det/...` 支持文件才能找到 commandlet、解析 native 基类；**仅为工具运行所需，未改任何 `.uc`** |
| 5 | 命令须显式 `-ini=Default.ini` | 命令行 | 不显式指定时 ucc 加载自带的 `official.ini`（UT2004 列表）导致编错包；显式指定后正确读取我们的 7 包列表 |

以上适配全部只发生在隔离副本 `/tmp/opencode/rebuild_compile/`，`rebuild/` 源码本体 0 改动。

---

## 3. 闭包第一轮编译（步骤 2）

### 3.1 命令原文与退出码

```bash
cd /tmp/opencode/rebuild_compile/System
./ucc-bin make -ini=Default.ini > /home/ou/Projects/postal_rebuilt/rebuild/ucc_trial.log 2>&1
# exit=1
```

原始日志：`rebuild/ucc_trial.log`（全文见附录 A，亦是本轮唯一编译日志）。

### 3.2 结果摘要

| 指标 | 实测 |
|---|---|
| 退出码 | **1**（失败） |
| 成功编出的新 `.u` 数 | **0 / 7** |
| 报错总数 | **3 error + 1 warning**（ucc 自报 `Failure - 3 error(s), 1 warning(s)`） |
| 编译中止点 | `UWindow`（前 3 包 Core/Engine/IpDrv 分析通过但未产出新 `.u`） |
| 新 error 分类 | ①native 不匹配类 1；②真源码问题 0；③工具/配置问题 2 |

**产出 `.u` 核验：** `System/` 下可见的 `Core.u`、`Engine.u`、`IpDrv.u` 与 Release 自带文件 SHA-256 **逐一完全相同**（即它们是从 UT2004 Release 拷来的原文件，不是本轮编译产物）；`UWindow.u`、`FPSGame.u`、`BaseFX.u`、`Postal2Game.u` **不存在**。全树无新生成 `.u`。因此本轮「编出 .u 数」为 0/7。

### 3.3 报错分类与计数

| 类别 | 条数 | 说明 |
|---|---:|---|
| ① native 不匹配 / 版本差异 | 1 | `UWindowWindow.uc(1933) : Error, Function 'ReplaceText' specifiers differ from original` |
| ② 真源码问题（lint 未抓到） | **0** | 本轮没有这类 |
| ③ 工具/配置问题 | 2 | 缺少 `#exec TEXTURE IMPORT` 引用的两个 `.PCX` 资源 |

### 3.4 每类代表例原文

**① native/版本差异（1 条）：**

```text
../UWindow/Classes/UWindowWindow.uc(1933) : Error, Function 'ReplaceText' specifiers differ from original
```

上下文（隔离副本 `UWindow/Classes/UWindowWindow.uc:1932`）：

```uc
final function ReplaceText(out string Text, string Replace, string With)
{
```

`ref/v1407-kizoky/UWindow/Classes/UWindowWindow.uc:1932` 同原文；其基类 `Console`（`Engine/Classes/Console.uc`）来自 UT2004 native `Engine.u`，该包中同名函数的 specifier（如 `final` 等）与 POSTAL 源码不一致。这是把 POSTAL 源码编译进 UT2004 native 基类的版本/ABI 差异表现，符合本步已知 caveat；不作为「POSTAL 源码真错误」判定，也不改代码迁就 UT2004 native。

**③ 工具/配置问题（2 条）：**

```text
Can't find file 'TEXTURES\Black.PCX' for import
../UWindow/Classes/UWindowWindow.uc(6) : Error, Import texture BlackTexture from TEXTURES\Black.PCX failed
Can't find file 'TEXTURES\White.PCX' for import
../UWindow/Classes/UWindowWindow.uc(7) : Error, Import texture WhiteTexture from TEXTURES\White.PCX failed
```

源码（第 5–7 行）：

```uc
#exec TEXTURE IMPORT NAME=BlackTexture FILE=TEXTURES\Black.PCX
#exec TEXTURE IMPORT NAME=WhiteTexture FILE=TEXTURES\White.PCX
```

隔离编译目录没有 `TEXTURES/Black.PCX`、`TEXTURES/White.PCX`（UT2004 Release 与 kizoky 源码树中均无这两个资源；`ref/v1407-kizoky/Editor/Textures/` 只有其它 PCX）。`#exec TEXTURE IMPORT` 需要构建时资源，本轮只搬了 `.uc` 未搬资源，属编译环境/配置缺失，不是源码语法或类型错误。

**warning（非 error，1 条，仅为记录）：**

```text
Parsing WindowConsole
../UWindow/Classes/WindowConsole.uc(18) : Warning, 'bTyping' obscures 'bTyping' defined in base class 'Console'.
```

---

## 4. 步骤 3：不扩全树（闭包卡住）

任务书规定「若闭包卡住：停在闭包，报告卡点，不扩」。本轮闭包 7 包 **0/7 编出**、UWindow 处中止，因此**未执行全树 40 包编译**。全树是否可编译仍未知。

---

## 5. 本步结论与边界

1. 已取得并校验 UT2004 现代化移植 `v1.0.0-rc.16` 的原生 Linux `ucc-bin`（51,109,210 bytes，SHA-256 与发布方一致），验活成功、无缺库。
2. 在隔离副本中用依赖顺序 7 包配置跑 `./ucc-bin make -ini=Default.ini`，编译在 UWindow 中止：**3 error（1 版本差异、2 缺资源）、1 warning、0 个新 `.u`**，真源码问题 **0 条**。
3. 未改 `rebuild/` 任何 `.uc`；所有适配只在隔离副本；未改 `ref/`、`game/`、sealed 包。
4. 编译状态仍为 **未编译成功**；全树 lint error=0 不等于编译通过。
5. **产出 `.u` 可加载性未验证**：本轮没有产出新 `.u`，且即便产出，该 ucc 的 native 类是 UT2004 的、不是 POSTAL 的，其 `.u` 是否能被 POSTAL 2 本体加载**不在本步范围、未验证**。

---

## 附录 A：编译原始日志全文（`rebuild/ucc_trial.log`）

```text
----------------------------Core - Release----------------------------
---------------------------Engine - Release---------------------------
----------------------------IpDrv - Release----------------------------
--------------------------UWindow - Release---------------------------
Analyzing...
Parsing WindowConsole
../UWindow/Classes/WindowConsole.uc(18) : Warning, 'bTyping' obscures 'bTyping' defined in base class 'Console'.
Parsing JoyMouseInteraction
Parsing UWindowBase
Parsing UWindowWindow
Can't find file 'TEXTURES\Black.PCX' for import
../UWindow/Classes/UWindowWindow.uc(6) : Error, Import texture BlackTexture from TEXTURES\Black.PCX failed
Can't find file 'TEXTURES\White.PCX' for import
../UWindow/Classes/UWindowWindow.uc(7) : Error, Import texture WhiteTexture from TEXTURES\White.PCX failed
../UWindow/Classes/UWindowWindow.uc(1933) : Error, Function 'ReplaceText' specifiers differ from original
Compile aborted due to errors.
Failure - 3 error(s), 1 warning(s)
```
