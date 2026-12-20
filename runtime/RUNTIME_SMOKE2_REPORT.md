# 运行时验证第 2 步 — 路径 C：i386 库塞副本（RUNTIME_SMOKE2_REPORT）

**日期：** 2026-12-20
**工程根：** `/home/ou/Projects/postal_rebuilt`
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`；fork 分支 `rebuild/stp-ucc-trial` head `187ed551`（第 1 步）
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，非 Steam v5100，BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`）
**证据等级：** `实测`（本步真实执行并观察）、`推断`（由符号/字符串/反汇编推导）、`未验证`（未实测）。跑不起来如实报新卡点。

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| 第 1 步卡点（x11 not available）是否解决 | **是**——补齐 32 位 X11/xcb/GL/ALSA/udev 库后，SDL 视频/输入初始化通过 | 实测 |
| 游戏能否启动 | **能**——进程稳定运行 5+ 分钟，窗口创建，画面持续渲染，资源加载（81 个 .u/.fuk/.uax 包句柄） | 实测 |
| 是否到主菜单并可交互 | **部分**——画面在渲染（主菜单背景/logo 动画），但受限于①X 逻辑帧缓冲 480×640 < 游戏窗口 1024×1280②无输入注入工具（xdotool 未装、XTest 不可用），**无法可视化确认菜单可交互、无法完成存读档** | 实测+未验证 |
| 存读档是否通 | **未验证**——游戏停在版权/主菜单加载阶段，未走到写盘环节；运行期间游戏**未写任何文件**（唯一写入是我要方改的 Default.ini） | 实测 |
| `game/` 本体是否改动 | **否**——运行前后 1151 文件快照逐字节一致 | 实测 |
| 库来源合规 | Debian bookworm 官方镜像，70 个 .deb 全部 SHA256 校验匹配，仅 `dpkg-deb -x` 解包取 .so，**未 dpkg -i、未动主机** | 实测 |
| glibc 兼容 | 库最高要求 GLIBC_2.36 / GLIBCXX_3.4.30，主机 32 位 glibc 2.41 / libstdc++ 3.4.33——**向后兼容 ✓** | 实测 |

**一句话：** 路径 C 成功——**游戏能在 Kali/Parrot 上启动并渲染了**（第 1 步的 x11 卡点彻底解决）；但「进主菜单可交互 + 存读档」受限于**虚拟屏配置（逻辑帧缓冲 480×640 装不下游戏窗口 1024×1280）+ 无输入注入工具**，本环境无法完成，如实报未验证。

---

## 1. 库收集（任务 1）

### 1.1 来源与合规（实测）

- **来源：** `http://deb.debian.org/debian`，`dists/bookworm/main/binary-i386/Packages.xz`（36MB 索引，62649 包）。
- **选 bookworm 而非 trixie 的理由：** 主机 32 位 glibc 2.41（Debian 13/trixie），bookworm 库要求 GLIBC≤2.36——**向后兼容**；若取 trixie 库可能要求更高符号。统一取 bookworm 最稳。
- **合规操作：** 下载 .deb → `dpkg-deb -x` 解包 → 只取 `.so*`（保留符号链接）→ 放入 `runtime/gamecopy/System/i386libs/`。**未 `dpkg -i` 安装、未改 apt 源、未动主机系统目录/配置。**
- **校验：** 70 个 .deb 的 SHA256 **全部与 Packages 索引匹配（70/70 OK，0 mismatch）**。

### 1.2 依赖闭包与补齐过程（实测）

从 11 个 dlopen 目标出发，BFS 解析 Debian Depends 闭包（修正了折叠行解析 bug 后），得 79 包闭包；跳过主机已提供的核心运行时（libc6/libstdc++6/libgcc-s1 等，避免 glibc 降级），下载 67 个 i386 .so 包。运行中逐个补漏：

| 轮次 | 卡点（原始报错） | 补的库 | 来源包 |
|---|---|---|---|
| 初始 | `x11 not available`（第 1 步） | 11 dlopen 目标 + xcb/GL/ALSA 闭包 | libx11-6 等 67 包 |
| run1 | `MESA-LOADER: failed to open radeonsi/swrast`（dri 路径） | （路径问题，非缺库）设 `LIBGL_DRIVERS_PATH` | — |
| run2 | `radeonsi_dri.so: libatomic.so.1: cannot open` | **libatomic1** | libatomic1 12.2.0-14+deb12u1 |
| run3 | `Could not initialize SDL: Could not initialize UDEV` | **libudev1** | libudev1 252.39-1~deb12u2 |
| run4 | ALSA `Unknown PCM default` + `libasound_module_conf_pulse.so` 缺 | （配置问题）gamecopy 内 asoundrc 指向 card1 | — |
| run6+ | 游戏启动成功，窗口 1024×1280 超出逻辑帧缓冲 480×640 | （显示配置，非缺库） | — |
| 补漏 | `libxcb-render.so.0` 初漏（BFS 未覆盖） | **libxcb-render0** | libxcb-render0 1.15-1 |

**最终 i386libs：158 个 .so 条目，225M，20 个关键库全部就位**（11 dlopen 目标 + 9 传递依赖）。完整清单见 `runtime/I386_LIBS_MANIFEST.txt`（70 个贡献包，逐包列出 .so）。

### 1.3 关键库清单（11 dlopen 目标 + 关键依赖，实测）

| 库 | 状态 | 来源包 版本 |
|---|---|---|
| libX11.so.6 | OK | libx11-6 2:1.8.4-2+deb12u2 |
| libXext.so.6 | OK | libxext6 2:1.3.4-1+b1 |
| libXcursor.so.1 | OK | libxcursor1 1:1.2.1-1 |
| libXinerama.so.1 | OK | libxinerama1 2:1.1.4-3 |
| libXi.so.6 | OK | libxi6 2:1.8-1+b1 |
| libXrandr.so.2 | OK | libxrandr2 2:1.5.2-2+b1 |
| libXss.so.1 | OK | libxss1 1:1.2.3-1 |
| libXxf86vm.so.1 | OK | libxxf86vm1 1:1.1.4-1+b2 |
| libGL.so.1 | OK | libgl1 1.6.0-1 |
| libasound.so.2 | OK | libasound2 1.2.8-1+b1 |
| libpulse-simple.so.0 | OK | libpulse0 16.1+dfsg1-2+b1 |
| libxcb.so.1 / -render0 / -shm0 | OK | libxcb1 / libxcb-render0 / libxcb-shm0 1.15-1 |
| libGLX.so.0 / libGLdispatch.so.0 | OK | libglx0 / libglvnd0 1.6.0-1 |
| libudev.so.1 | OK | libudev1 252.39-1~deb12u2 |
| libatomic.so.1 | OK | libatomic1 12.2.0-14+deb12u1 |
| libdrm.so.2 | OK | libdrm2 2.4.114-1+b1 |

### 1.4 glibc 版本兼容核查（实测）

- **i386 库最高 GLIBC 符号要求：** `GLIBC_2.36`（bookworm）；无库要求 `GLIBC_2.42+`。
- **主机 32 位 glibc：** `2.41`（Debian GLIBC 2.41-12+deb13u4）。
- **GLIBCXX：** 库最高要求 `3.4.30`；主机 libstdc++ 提供到 `3.4.33`。
- **结论：向后兼容 ✓**——库要求的符号版本全部 ≤ 主机提供版本。**未发生 glibc 符号缺失/版本冲突。**

---

## 2. 冒烟重试（任务 2）

### 2.1 启动方式（实测）

- **脚本：** `runtime/launch_game2.sh`（路径 C 版）。关键环境变量：
  - `LD_LIBRARY_PATH=runtime/gamecopy/System/i386libs:runtime/gamecopy/System`（让游戏自带 32 位 SDL2 dlopen 到补齐的库）
  - `LIBGL_DRIVERS_PATH=runtime/gamecopy/System/i386libs/dri`（Mesa DRI 驱动路径，否则搜主机 64 位路径失败）
  - `ALSA_CONFIG_PATH=runtime/gamecopy/System/asoundrc`（副本内 ALSA 配置，default→card1，不动主机 `~/.asoundrc`）
  - `DISPLAY=:0`、`SDL_VIDEODRIVER=x11`、`SDL_AUDIODRIVER=alsa`
- **gamecopy 副本：** `cp -a "game/POSTAL 2" runtime/gamecopy`（game/ 只读，一切在副本做）。

### 2.2 逐轮卡点与解决（实测，原始报错留存 `runtime/logs/smoke2_run*.log`）

| 轮 | 日志 | 卡点 | 解决 |
|---|---|---|---|
| 1 | `smoke2_run1.log` | `MESA-LOADER: failed to open radeonsi: /usr/lib/dri/radeonsi_dri.so`（搜主机 64 位路径） | 设 `LIBGL_DRIVERS_PATH` 指向副本 dri |
| 2 | `smoke2_run2.log` | `radeonsi_dri.so: libatomic.so.1: cannot open` | 补 libatomic1（i386） |
| 3 | `smoke2_run3.log` | `Couldn't initialize SDL: Could not initialize UDEV` | 补 libudev1（i386） |
| 4 | `smoke2_run4.log` | ALSA `Unknown PCM default` + `libasound_module_conf_pulse.so` 缺 | gamecopy 内 asoundrc：default→card1（ALC887-VD Analog） |
| 6 | `smoke2_run6.log` | **无报错**——游戏启动到版权画面，音频正常 | — |
| 7+ | `smoke2_run7.log` | 游戏窗口 1024×1280 > X 逻辑帧缓冲 480×640（显示受限，非游戏卡死） | 见 §2.4 |

### 2.3 启动成功证据（实测）

**run6 起游戏干净启动**，日志（`smoke2_run6.log`/`run7.log`）：
```
Postal 2
Copyright 2023 Running With Scissors Studios LLC.
Unreal Engine
Copyright 2001 Epic Games, Inc.
```
（无 ALSA 报错、无 libGL 报错、无 SDL 报错）

**进程健康（run7，pid 3314115）：**
- 稳定运行 **5 分 12 秒**，状态 `Sl`（多线程睡眠），CPU ~21%，RSS ~940MB。
- **238 个打开文件句柄**，其中 **81 个游戏资源包**（.u/.fuk/.uax：Core.u、UTBrowser.u、DudeDialog.uax、Paradise Lost 动画等）——引擎持续加载/渲染，**非卡死**。

**窗口与渲染（实测）：**
- X 窗口 `0x0180001b "POSTAL 2"`，`Map State: IsViewable`，几何 1024×1280 @ (0,0)。
- 多张 root 截图（`runtime/evidence/smoke2_run{7,8,9}.png`）显示**画面持续变化**：红褐色火焰纹理动画 + 右下角物体边缘移动——**游戏在持续渲染**（主菜单背景/logo 动画的典型表现）。

### 2.4 未达成项与根因（如实，不硬凑）

| 冒烟目标 | 结果 | 根因 | 等级 |
|---|---|---|---|
| 启动到主菜单 | **部分**——画面在渲染（疑似主菜单背景/logo），但无法确认是否到可交互菜单 | X 逻辑帧缓冲 480×640 < 游戏窗口 1024×1280，截图只露局部；无输入工具无法操作菜单 | 实测+未验证 |
| 开新游戏进第一关能走动 | **未达成** | 同上（无法交互） | 未验证 |
| 存档 | **未达成** | 游戏未走到写盘环节；运行期间**游戏未写任何文件** | 实测 |
| 读档 | **未达成** | 无存档可读 | 实测 |
| `.usa` 生成 | **未产生** | 同上 | 实测 |

**根因分析（实测）：**
1. **显示受限：** X server 逻辑帧缓冲 480×640（`root.get_geometry()` 实测），但物理屏 1024×1280 竖屏、游戏窗口 1024×1280。这是 X 坐标变换/缩放配置不一致（`xrandr` 显示 DP-0 1024x1280，但 root 逻辑 480×640）。截图工具（import/xwd/python-xlib）只能抓逻辑帧缓冲，故只露游戏画面一角。**改 X 屏幕分辨率属「动主机显示配置」，铁律禁止，未做。**
2. **无输入注入工具：** `xdotool`/`xte`/`wtype` 均未装（`command -v` 实测 MISSING）；python-xlib 无 XTest 扩展（`from Xlib.ext import test` 失败）；XSendEvent 对 grab 了键盘的游戏窗口可能无效。**铁律「不下载新工具」，未装 xdotool。** 故无法向游戏发送按键/鼠标完成菜单交互。
3. **游戏本身无故障：** 进程稳定、资源加载、画面渲染——**引擎层完全正常**，受限纯为显示/输入环境。

### 2.5 崩溃/卡死复现（实测）

- **无崩溃、无卡死。** 游戏进程 5+ 分钟稳定（Sl 状态，CPU 21%，RSS 940MB 平稳）。
- 第 1 步的 `x11 not available` 卡点**已彻底解决**（补齐库后不再出现）。
- 干净停止：`pkill -f 'postal2-bin$'` 后进程正常退出，无残留。

---

## 3. 落点与清单（任务 3）

### 3.1 存档/配置/日志实际落点（实测）

| 项 | 结论 | 等级 | 依据 |
|---|---|---|---|
| 游戏运行写入的文件 | **仅 `runtime/gamecopy/System/Default.ini`**（且是我要方改分辨率写的，非游戏写） | 实测 | `find -newermt` 运行时段扫描 |
| 游戏是否写配置/存档/日志 | **否**——游戏停在版权/主菜单加载阶段，未走到写盘环节；UE2 默认不写日志文件（只 stdout） | 实测 | 同上；`~/.config`/`~/.local` 无游戏相关写入 |
| `.usa` 存档 | **未产生**（游戏未存档） | 实测 | `find *.usa` 无结果 |
| 落点约定 | `~/.config` 和/或 `~/.local`（据 uninstall.sh 自述）；**本环境未实际触发** | 推断 | uninstall.sh 文本；实际未写盘 |
| 日志 | 仅 stdout（`runtime/logs/smoke2_run*.log` 由我要方重定向捕获），游戏不写日志文件 | 实测 | 运行时段无新 .log/.txt |

**诚实声明：** 因游戏未走到「开新游戏/存档」环节，**存档/配置的实际落点未验证**（约定推断为 `~/.config`/`~/.local`，但本环境未触发写盘）。

### 3.2 后续 10 个运行时目标可测性分级更新

| # | 验证目标 | 第 1 步分级 | **第 2 步更新** | 说明 |
|---|---|---|---|---|
| 1 | GUR-061 跨层指针同一性/守恒 | 需调试器 | **需调试器**（游戏已能跑，gdb attach 可行） | 游戏进程稳定，可 gdb attach 断点查对象地址 |
| 2 | Travel 回调接受（Pre/Accept/Post） | 需日志注入/调试器 | **需日志注入或调试器** | 游戏能跑；调试器断 `execClientTravel 0x0827e5c0` 可行；日志注入须改 rebuild/ 脚本（须批准） |
| 3 | BeginPlay vs PostLoadGame 顺序 | 需调试器 | **需调试器** | 同上，gdb 断 eventBeginPlay/PostLoadGame 看调用栈 |
| 4 | 死亡掉武器（DropFrom vs DestroyAllInventory） | 需游戏可玩+调试器 | **需游戏可玩（受限）+调试器** | 游戏能跑但**无法交互进游戏内**（无输入工具）；调试器断 execDestroy 可行，但触发死亡需游戏内操作 |
| 5 | GameState struct travel | 需调试器+.usa 授权 | **需调试器+.usa 授权** | 同 #1；.usa 内容须 C5 授权 |
| 6 | SaveResult 前提 | 需游戏可玩 | **需游戏可玩（受限）** | 存档需游戏内操作，当前无法交互 |
| 7 | autosave 触发源 | 需游戏可玩 | **需游戏可玩（受限）** | 同上 |
| 8 | AI 行为逻辑 | 需游戏可玩+调试器 | **需游戏可玩（受限）+调试器** | 同 #4 |
| 9 | `.usa` 存档实际内容 | 需 C5 授权 | **需 C5 授权**（且须先能存档） | 当前无 .usa 产生 |
| 10 | weekend mode / day 交互 | 需游戏可玩 | **需游戏可玩（受限）** | 同 #6 |

**分级汇总更新：**
- **游戏已能启动运行**（第 1 步全阻塞 → 第 2 步引擎层通），**调试器类目标（#1 #2 #3 #5）现在理论上可测**（gdb attach 稳定进程）。
- **游戏内交互类目标（#4 #6 #7 #8 #10）仍受限**——根因是**无输入注入工具 + 显示受限**，非游戏问题。要解锁须：① 装 xdotool（**须批准**，违铁律「不下载新工具」）或 ② 解决 X 显示配置使窗口完整可见 + 物理操作。
- **`.usa` 类（#5 #9）仍须 C5 授权**，且须先能存档。
- **本步新解锁：** 游戏引擎层运行时验证（进程行为、资源加载、调试器 attach）**现在可行**。

---

## 4. 铁律遵守核查（实测）

| 铁律 | 遵守情况 | 证据 |
|---|---|---|
| game/ 本体只读，一切在副本做 | **遵守** | 运行前后 1151 文件快照 diff 一致；副本 `runtime/gamecopy` 内操作 |
| 不往系统目录装库、不改 apt 源、不动主机配置 | **遵守** | .deb 仅 `dpkg-deb -x` 解包取 .so 到 gamecopy；未 `dpkg -i`；未改 `/etc/apt`；ALSA 配置放 gamecopy 内经 `ALSA_CONFIG_PATH` 加载，未动 `~/.asoundrc` |
| 下载来源写明（包名+版本+URL），校验和 | **遵守** | Debian bookworm 官方镜像；`runtime/I386_LIBS_MANIFEST.txt` 列 70 包名+版本；70/70 SHA256 校验匹配 |
| 不下载来源不明预编译包 | **遵守** | 全部来自 `deb.debian.org` 官方 |
| 结论标证据等级 | **遵守** | 全文实测/推断/未验证标注 |
| 跑不起来如实报新卡点 | **遵守** | §2.2 逐轮原始报错留存 `runtime/logs/smoke2_run*.log` |
| 不读/写/删 `.usa` | **遵守** | 本步无 .usa 产生，未触碰 |
| 不下载新工具 | **遵守** | 未装 xdotool 等；输入注入受限如实报未验证 |

---

## 5. 交付物与分支

- **报告：** `runtime/RUNTIME_SMOKE2_REPORT.md`（本文件）
- **库清单：** `runtime/I386_LIBS_MANIFEST.txt`（70 贡献包，逐包 .so，含来源/版本/SHA256 校验说明）
- **启动脚本：** `runtime/launch_game2.sh`（路径 C 版：LD_LIBRARY_PATH + LIBGL_DRIVERS_PATH + ALSA_CONFIG_PATH）
- **ALSA 配置：** `runtime/gamecopy/System/asoundrc`（副本内，default→card1）
- **日志证据：** `runtime/logs/smoke2_run{1,2,3,4,6,7}.log`（逐轮卡点原始报错）
- **截图证据：** `runtime/evidence/smoke2_run{7,8,9}.png` + `smoke2_root.png` + `smoke2_full.png`（画面渲染证据）
- **分支：** 沿用 `rebuild/stp-ucc-trial`
- **`game/` 未动：** 运行前后快照一致（§4）

---

## 6. 未验证项清单（诚实声明）

- **游戏是否到可交互主菜单**——画面在渲染但无法操作确认（无输入工具 + 显示受限）。
- **开新游戏/进第一关/走动/存档/读档**——均未实测（无法交互）。
- **存档/配置实际落点**——游戏未写盘，约定推断为 `~/.config`/`~/.local` 未触发。
- **`.usa` 内容**——未产生，未触碰。
- **游戏内运行时行为**（AI/掉落/travel 等）——须游戏可玩 + 调试器，当前受限。
- **X 显示配置不一致的根因**（逻辑帧缓冲 480×640 vs 物理 1024×1280）——未深查（属主机显示配置，铁律不动）。
- **`ReadToken: Bad quoted string` 警告来源**——ini 解析期非致命警告，未深查（第 1 步遗留）。

---

## 7. 结论

1. **路径 C 成功：** 补齐 70 个 Debian bookworm i386 包（仅解包取 .so，SHA256 全校验），游戏自带 32 位 SDL2 经 `LD_LIBRARY_PATH` dlopen 到这些库——**第 1 步的 `x11 not available` 卡点彻底解决**。
2. **游戏能启动并渲染：** 进程稳定 5+ 分钟，窗口创建，画面持续渲染（火焰纹理动画），81 个资源包句柄加载——**引擎层完全正常**。
3. **逐轮补库：** libatomic1（mesa dri 依赖）→ libudev1（SDL 输入）→ ALSA asoundrc（音频 default 设备）——逐个卡点解决，原始报错留存。
4. **glibc 兼容：** 库要求 GLIBC≤2.36 / GLIBCXX≤3.4.30，主机 2.41 / 3.4.33——向后兼容，无符号冲突。
5. **受限项如实报：** 「进主菜单可交互 + 存读档」受限于①X 逻辑帧缓冲 480×640 < 游戏窗口 1024×1280②无输入注入工具（xdotool 未装、XTest 不可用）——**非游戏故障**，标未验证，不硬凑。
6. **铁律全守：** game/ 未动、未装库到系统、未改 apt、下载来源合规、未下载新工具、未碰 .usa。
7. **后续解锁：** 调试器类运行时目标（GUR-061 指针、travel 回调、BeginPlay/PostLoadGame 顺序）现在理论上可测（gdb attach 稳定进程）；游戏内交互类仍受限（须输入工具/显示解决，须批准）。

---

**报告结束。** 路径 C 验证了「i386 库塞副本」可行且游戏能跑起来；存读档受环境显示/输入限制未验证，如实报告。等用户决策是否解锁输入工具/显示配置以继续深度验证。
