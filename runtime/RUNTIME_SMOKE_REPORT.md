# 运行时验证第 1 步 — 环境与冒烟（RUNTIME_SMOKE_REPORT）

**日期：** 2026-12-20
**工程根：** `/home/ou/Projects/postal_rebuilt`
**游戏：** `game/POSTAL 2/System/postal2-bin`（ELF32，未 strip，BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`，非 Steam v5100）
**上游：** `https://github.com/wxm0394/postal2` main `b266c9e3`（PR #1 已 merge，原生二十一步封存落地）
**分支：** `rebuild/stp-ucc-trial`（沿用，见 §6）
**证据等级：** `实测`（本步真实执行命令/启动并观察）、`推断`（由符号/字符串/反汇编推导）、`未验证`（未实测）。**跑不起来如实报卡点，不硬凑。**

---

## 0. 结论速览（TL;DR）

| 项 | 结果 | 等级 |
|---|---|---|
| 游戏能否启动到主菜单 | **否——卡在 SDL 视频初始化** | 实测 |
| 卡点根因 | 系统**缺全部 32 位 X11/Mesa/ALSA 客户端库**；游戏自带 32 位 SDL2 需 dlopen `libX11.so.6` 等，全盘只有 x86_64 版本 | 实测 |
| 能否补救（装库） | **Parrot i386 仓库不提供任何 i386 二进制包**（索引里 34320 个包全是 `Architecture: all`），`apt install libx11-6:i386` 无候选——**非「没装」而是「仓库没有」** | 实测 |
| 冒烟（进菜单/开新游戏/存读档） | **未达成**——游戏在 `USDLClient::USDLClient` 构造阶段即退出，未走到任何文件写入 | 实测 |
| `game/` 是否被改动 | **否**——运行前后 1151 文件快照逐字节一致（大小+mtime+路径） | 实测 |
| 存档/配置/日志落点 | 约定在 `~/.config` 或 `~/.local`（uninstall.sh 自述）；**本次失败运行未产生任何此类文件** | 实测+推断 |
| 后续运行时目标可测性 | **当前环境全部阻塞**——须先解决 32 位图形/音频库，才能逐项实测 | 实测 |

**一句话：** 静态线已收官，但**运行时验证在本机当前状态下无法启动游戏**——缺 32 位 X11/Mesa/ALSA 运行库，且 Parrot i386 仓库无对应二进制包可装。需用户决策补救路径（见 §5）。

---

## 1. 运行环境盘点（任务 1）

### 1.1 系统 / 架构 / 显示 / 音频（实测）

| 项 | 值 |
|---|---|
| 发行版 | Parrot Security 6.3 (lorikeet)，内核 `6.11+parrot-amd64` |
| 主机架构 | x86_64；`dpkg --print-foreign-architectures` = **i386**（已启用多架构） |
| 显示 | **X11**（`XDG_SESSION_TYPE=x11`，`DISPLAY=:0`，Xorg pid 2380，lightdm 启动）；无 Wayland |
| GPU | AMD Radeon Vega 8（radeonsi, raven, ACO, Mesa 25.0.7）；`direct rendering: Yes`；**OpenGL 4.6 Compatibility** |
| 屏幕 | DisplayPort-0 主显 480×640@59.94（`xrandr` 实测） |
| 音频服务 | **无 PulseAudio / PipeWire 进程在跑**（`pactl info` → 拒绝连接）；`/dev/snd/` 有 ALSA 设备节点（controlC0/hwC0D0/pcmC0D7p 等） |
| Steam 客户端 | **未运行**（`pgrep steam` 无结果） |
| 磁盘 | `/home` 466G 总 / 204G 可用（57% 已用） |
| 32 位运行库基础 | `libc6-i386` / `lib32gcc-s1` / `lib32stdc++6`（amd64 包内 32 位库，装于 `/usr/lib32`，`/lib32 → usr/lib32` 符号链接） |

### 1.2 postal2-bin 依赖库实查（ldd 全文，实测）

```
	linux-gate.so.1 (0xf7f1e000)
	libSDL2-2.0.so.1 => /home/ou/Projects/postal_rebuilt/game/POSTAL 2/System/libSDL2-2.0.so.1 (0xf7df9000)
	libsteam_api.so => /home/ou/Projects/postal_rebuilt/game/POSTAL 2/System/libsteam_api.so (0xf7a76000)
	libdl.so.2 => /lib32/libdl.so.2 (0xf7a53000)
	libstdc++.so.6 => /lib32/libstdc++.so.6 (0xf77e5000)
	libm.so.6 => /lib32/libm.so.6 (0xf76c8000)
	libgcc_s.so.1 => /lib32/libgcc_s.so.1 (0xf7690000)
	libpthread.so.0 => /lib32/libpthread.so.0 (0xf768b000)
	libc.so.6 => /lib32/libc.so.6 (0xf744e000)
	/lib/ld-linux.so.2 (0xf7f20000)
```

**ldd 全部解析成功，无 "not found"**——但这是**误导性顺利**：`ldd` 只检查**直接** DT_NEEDED 依赖。游戏自带的 32 位 `libSDL2-2.0.so.1` 本身**不链接** X11（`ldd libSDL2-2.0.so.1` 只有 libm/libdl/libpthread/libc），而是**运行时 dlopen** X11/Mesa/ALSA 库——`ldd` 看不到这一层。

### 1.3 缺失库清单（核心卡点，实测）

游戏自带 32 位 SDL2（`libSDL2-2.0.so.1`，BuildID `68ccf7a7`）通过 `SDL_DYNX11FN_*` / `SDL_DYNLOAD` 机制 dlopen 以下库。**逐一在 `/lib32`、`/usr/lib32`、`/lib/i386-linux-gnu`、`/usr/lib/i386-linux-gnu` 查找，全部缺失：**

| dlopen 目标 | 用途 | i386 版本 | amd64 版本（参考） |
|---|---|---|---|
| `libX11.so.6` | X11 核心（**致命**，视频初始化必需） | **MISSING** | `/usr/lib/x86_64-linux-gnu/libX11.so.6` ✓ |
| `libXext.so.6` | X11 扩展 | **MISSING** | ✓ |
| `libXcursor.so.1` | 光标主题 | **MISSING** | ✓ |
| `libXinerama.so.1` | 多屏 | **MISSING** | ✓ |
| `libXi.so.6` | 输入扩展 | **MISSING** | ✓ |
| `libXrandr.so.2` | 分辨率调整 | **MISSING** | ✓ |
| `libXss.so.1` | 屏保扩展 | **MISSING** | ✓ |
| `libXxf86vm.so.1` | VM 模式 | **MISSING** | ✓ |
| `libGL.so.1` | OpenGL（Mesa） | **MISSING** | ✓ |
| `libasound.so.2` | ALSA 音频 | **MISSING** | ✓ |
| `libpulse-simple.so.0` | PulseAudio（备选音频） | **MISSING** | ✓ |

**根因（实测）：** Parrot 的 i386 仓库镜像**不提供任何 i386 架构二进制包**。实查 `/var/lib/apt/lists/deb.parrot.sh_parrot_dists_echo_main_binary-i386_Packages`（36MB，34320 个包）：
```
awk '/^Architecture: i386/{c++} /^Package:/{p++} END{...}'
→ i386 arch entries: 0（空）  total packages: 34320
grep '^Architecture:' | sort | uniq -c
→ 34320 Architecture: all   （全部是 all 架构，无一是 i386）
```
即 `apt-cache policy libx11-6:i386` / `libgl1:i386` / `libasound2t64:i386` 等**全部无候选版本**。**这不是「库没装」，是「仓库根本没有 i386 二进制」**——`apt install <pkg>:i386` 会报 `E: 无法定位软件包` / `no installation candidate`。

**全盘确认：** `find / -name 'libX11.so.6'` 只返回 x86_64 版本（系统 + flatpak runtime），**无任何 32 位 libX11**；游戏目录也不自带 X11 库。

### 1.4 配置文件 / 存档落点（实测 + 推断）

| 项 | 结论 | 等级 | 依据 |
|---|---|---|---|
| 配置/存档约定目录 | `~/.config` 和/或 `~/.local` | 推断 | `uninstall.sh` 自述（ru/en 双语文本）：「Файлы настроек (сохранений) обычно находятся в ~/.config или/и в ~/.local」/「config (save) files are usually in ~/.config or/and ~/.local」 |
| 游戏内 ini（只读模板） | `game/POSTAL 2/System/{Default,DefUser,JoyButtons,Subtitles,Version}.ini` | 实测 | `find` 实查；`Version.ini` = `InstalledType=Steam / InstalledVersion=5100`（与「非 Steam v5100」吻合） |
| Default.ini 关键段 | `RenderDevice=OpenGLDrv.OpenGLRenderDevice`、`AudioDevice=ALAudio.ALAudioSubsystem`、`SaveExt=usa`、`MapExt=fuk`、`LocalMap=Startup.fuk`、`Map=Index.fuk` | 实测 | `Default.ini` 实读 |
| 运行前用户目录基线 | `~/.config`、`~/.local/share` 均**无** postal/scissors/rws 相关目录 | 实测 | `ls | grep -i` 无结果；运行前后 `ls` 快照 diff 一致 |
| 本次失败运行产物 | **无任何** `.usa`/`.log`/`.ini` 写入（游戏目录、用户目录均无新增） | 实测 | 运行前后快照 diff；gamecopy 内除复制本体外无新文件 |

**推断（未验证）：** 成功运行后，UE2 系游戏通常把用户配置写为 `<游戏目录>/System/*.ini`（若可写）或 `~/.config/<App>/`；存档 `.usa` 预期落在 `System/` 或用户存档目录。**因游戏未走到写入阶段，实际落点未验证。**

---

## 2. 冒烟启动（任务 2）——未达成，如实记录

### 2.1 启动方式（实测）

- **游戏目录只读约束**：`game/` 不可改。故采用**可写副本**策略：`cp -a "game/POSTAL 2" runtime/gamecopy`，在副本内运行（日志/存档/配置全部收敛到 `runtime/`）。
- **启动脚本**：`runtime/launch_game.sh`（见附录 A）。关键环境变量：`DISPLAY=:0`、`SDL_VIDEODRIVER=x11`、`SDL_AUDIODRIVER=alsa`。
- **run.sh 不可用**：`game/POSTAL 2/run.sh` 实为**损坏的二进制**（`file` = "sh script executable (binary data)"，内容是 yad 对话框程序的残片字符串），**非有效启动脚本**，弃用。

### 2.2 两次启动尝试与原始报错（实测）

**第 1 次（`runtime/logs/smoke_stdout.log` / `evidence/smoke1_x11_fail.log`）**——nohup 后台，未继承 DISPLAY：
```
[launch] cwd=/home/ou/Projects/postal_rebuilt/runtime/gamecopy/System
[launch] starting 2026-12-20T21:18:19+08:00
ReadToken: Bad quoted string
ReadToken: Bad quoted string
POSTAL 2 Build Apr 17 2023 16:41:07

OS: Parrot Security 6.3 (lorikeet)
CPU: AuthenticAMD Unknown processor @ 3493 MHz
Video: No Video
Level: None

Couldn't initialize SDL: x11 not available

History: USDLClient::USDLClient <- UGameEngine::Init <- InitEngine

Exiting due to error
```

**第 2 次（`smoke2_stdout.log` / `evidence/smoke2_x11_fail.log`）**——修正脚本显式 `export DISPLAY=:0` 后：
```
（与第 1 次相同）
Couldn't initialize SDL: x11 not available
History: USDLClient::USDLClient <- UGameEngine::Init <- InitEngine
Exiting due to error
```

**手动前台复核**（`DISPLAY=:0 SDL_VIDEODRIVER=x11 timeout 5 ./postal2-bin`）：同样 `Couldn't initialize SDL: x11 not available`。

### 2.3 报错解读（实测 + 推断）

- **游戏本体初始化正常**：banner（`POSTAL 2 Build Apr 17 2023`）、OS/CPU 探测均打印成功——说明 ELF 加载、`appInit`、引擎早期初始化**没问题**。
- **卡点 = SDL 视频子系统**：`USDLClient::USDLClient <- UGameEngine::Init <- InitEngine` 构造即失败，错误串 `Couldn't initialize SDL: x11 not available`。
- **`ReadToken: Bad quoted string` ×2**：出现在 banner 前，属**非致命警告**（ini/配置解析期），未阻断到 SDL 初始化；来源未深查（**未验证**），不影响主卡点结论。
- **根因链（实测坐实）**：`USDLClient` 构造 → SDL2 视频初始化 → SDL2 dlopen `libX11.so.6`（i386）→ **文件不存在** → `x11 not available` → `UGameEngine::Init` 失败 → `Exiting due to error`。

### 2.4 冒烟目标达成情况

| 冒烟目标 | 结果 | 等级 |
|---|---|---|
| 启动到主菜单 | **未达成**（SDL 视频初始化失败） | 实测 |
| 开新游戏进第一关、能走动 | **未达成**（未进到游戏内） | 实测 |
| 存一个档 | **未达成**（未进入游戏，无存档动作） | 实测 |
| 退回菜单、读档回来 | **未达成** | 实测 |
| `.usa` 文件生成（存在/大小/时间） | **未达成**（无任何 `.usa` 产生） | 实测 |
| 崩溃/卡死复现步骤 | **可稳定复现**：`cd runtime/gamecopy/System && DISPLAY=:0 ./postal2-bin` → 必现 `x11 not available` 退出（非随机崩溃，是确定性依赖缺失） | 实测 |

**清理：** 两次失败运行未产生任何文件写入；`runtime/gamecopy`（6.3G 副本）已删除以释放空间，**日志证据保留**于 `runtime/logs/` 与 `runtime/evidence/`。

---

## 3. 验证目标清单对齐（任务 3）——可测性分级

以下目标源自 `native/` 报告中标「须运行时」项。**当前环境（缺 32 位图形/音频库）全部阻塞**；分级基于「解决依赖后能否在本环境测」：

| # | 验证目标 | 来源（native/） | 当前可测？ | 所需额外手段 | 分级 |
|---|---|---|---|---|---|
| 1 | **GUR-061 跨层指针同一性/守恒**（库存/GameState 旅行载体） | T20-12/13/19/21 | 否 | 调试器（gdb attach）+ 对象地址断点；或日志注入打印指针 | 需调试器 |
| 2 | **Travel 回调接受**（PreTravel→AcceptInventory→PostTravel 三段） | T20-08/13 | 否 | 日志注入（`log` 语句）+ 观察旅行时序；或调试器断 `execClientTravel 0x0827e5c0` | 需日志注入/调试器 |
| 3 | **BeginPlay vs PostLoadGame 顺序**（ admitted 断链） | T20-14 | 否 | 调试器断 `UObject::eventBeginPlay`/`PostLoadGame` 看调用栈先后 | 需调试器 |
| 4 | **死亡掉武器**（DropFrom spawn Pickup vs DestroyAllInventory） | T20-20 | 否 | 游戏内实测（进游戏杀 NPC 看掉落）+ 日志；或调试器断 `execDestroy` | 需游戏可玩 + 调试器 |
| 5 | **GameState struct travel**（ExportTravel TMap 跨旅行） | T20-12/19 | 否 | 调试器检查 TMap 内容跨旅行前后；或存档二进制对比（**须 C5 授权读 .usa**） | 需调试器 + .usa 授权 |
| 6 | **SaveResult 前提**（存档成功条件） | T20-05/19 | 否 | 游戏内存档 + 观察 `.usa` 生成 + 日志 | 需游戏可玩 |
| 7 | **autosave 触发源** | T20-05/19 | 否 | 游戏内长时间游玩触发 + 观察 `.usa` 时间戳 | 需游戏可玩 |
| 8 | **AI 行为逻辑**（决策/阈值，T20-17 边界） | T20-17 | 否 | 游戏内观察 + 调试器断 AI exec | 需游戏可玩 + 调试器 |
| 9 | **`.usa` 存档实际内容** | C5 边界 | 否 | **须用户 C5 授权**读/解析存档字节 | 需 C5 授权 |
| 10 | **weekend mode / day 交互**（GUR-045/050） | T20-19 | 否 | 游戏内跨日实测 + 日志 | 需游戏可玩 |

**分级汇总：**
- **需调试器（gdb attach / 断点 / 调用栈）**：#1 #2 #3 #4 #5 #8
- **需游戏可玩（进游戏实测）**：#4 #6 #7 #8 #10
- **需日志注入（改脚本 `log` 语句，**须先批准改 rebuild/ 脚本**）**：#2 #4 #10
- **需 C5 授权（读 .usa 字节）**：#5 #9
- **当前环境全部阻塞**：是——**前提是先解决 §1.3 的 32 位库缺口**，游戏能启动进菜单后，上述才逐项可测。

**诚实声明：** 本步**未实测**任何上述目标（游戏跑不起来）。所有「可测性」判断为**推断**（基于静态结论 + 环境能力），非实测结果。

---

## 4. 铁律遵守核查（实测）

| 铁律 | 遵守情况 | 证据 |
|---|---|---|
| 游戏本体只读，不改 `game/` | **遵守** | 运行前后 1151 文件快照（大小+mtime+路径）diff 一致；采用 `runtime/gamecopy` 副本运行 |
| 运行产物先备份再动，产出放 `runtime/` | **遵守** | 所有日志/脚本/证据在 `runtime/`；`~/.config`/`~/.local/share` 运行前后 diff 一致（未触碰） |
| 不下载新工具 | **遵守** | 未安装任何包；仅用现有 `ldd`/`objdump`/`strings`/`apt-cache`/`dpkg`（只查不装） |
| 缺 32 位库先报告清单等批准 | **遵守** | §1.3 列全清单 + 根因（仓库无 i386 二进制）；**未擅自安装**，停在此处等决策 |
| 不联网（游戏内网络不碰） | **遵守** | 游戏未联网（未起来）；`apt` 仅本地缓存查询，未 `apt update` 拉新索引 |
| 结论标证据等级 | **遵守** | 全文 `实测`/`推断`/`未验证` 标注 |
| 跑不起来如实报卡点 | **遵守** | §2 完整原始报错 + 复现步骤，不硬凑 |
| 不读/写/删 `.usa` | **遵守** | 本次无 `.usa` 产生，未触碰任何存档 |

---

## 5. 卡点与补救路径（需用户决策）

**卡点：** 游戏无法启动，因缺 32 位 X11/Mesa/ALSA 库，且 **Parrot i386 仓库无 i386 二进制包可装**。

**可选补救路径（按推荐度排序，均需用户批准）：**

| 路径 | 说明 | 可行性 | 风险 |
|---|---|---|---|
| **A. 加 Debian i386 源** | Parrot 基于 Debian；加 `deb [arch=i386] http://deb.debian.org/debian bookworm main` 拉真正的 i386 包，再 `apt install libx11-6:i386 libgl1:i386 libasound2t64:i386 ...` | **高**（Debian 官方有完整 i386 仓库） | 需联网；i386/amd64 混装可能引入 libc 版本冲突（Parrot glibc 2.41 vs Debian bookworm 2.36）——**须谨慎，建议先 chroot/容器** |
| **B. 容器/chroot 跑 32 位环境** | 起一个 i386 或 multilib 容器（docker/podman/chroot），把游戏 + 32 位库放进去跑 | **中**（隔离干净，不污染主机） | 需容器运行时；X11 转发（`-v /tmp/.X11-unix`）+ 音频（`--device /dev/snd`）配置 |
| **C. 找现成 32 位库塞进 gamecopy** | 从别处（Debian i386 deb / 其他机器）拷 i386 `libX11.so.6` 等 11 个库到 `runtime/gamecopy/System/`，用 `LD_LIBRARY_PATH` 加载 | **中**（不动主机，只动副本） | 库版本须与游戏 SDL2 兼容；glibc 符号版本须匹配（游戏 for glibc 2.6.24，较宽松） |
| **D. 用 Wine/Proton 跑 Windows 版** | 放弃 Linux 原生，用 Wine 跑 `Postal2.exe`（Windows 版） | **低**（偏离「Linux 原生验证」目标） | 引入 Wine 层不确定性，与「验证 Linux 原生二进制」目标相悖 |
| **E. 放弃运行时验证** | 静态线已收官，运行时验证因环境不可行而终止 | — | 丢失「须运行时」项的实测机会 |

**我的建议：路径 C（找现成 32 位库塞副本）最轻量**——不动主机、不联网装包、只动 `runtime/gamecopy`，且游戏 `for GNU/Linux 2.6.24` 对 glibc 版本要求宽松，i386 库兼容概率高。**但须用户批准**（涉及从外部获取库文件）。

**在用户决策前，本步到此为止，不擅自行动。**

---

## 6. 交付与分支

- **交付物：** `runtime/RUNTIME_SMOKE_REPORT.md`（本文件）+ `runtime/launch_game.sh` + `runtime/logs/smoke{,2}_stdout.log` + `runtime/evidence/smoke{1,2}_x11_fail.log`。
- **分支：** 沿用 `rebuild/stp-ucc-trial`（与原生二十一步同分支，便于追溯）。**未新建 `runtime/verify` 分支**——如需独立分支请告知。
- **提交：** 见本步 commit（`git log -1`）。
- **`game/` 未动**：运行前后快照一致（§4）。

---

## 附录 A：启动脚本 `runtime/launch_game.sh`

```bash
#!/bin/bash
# 运行时验证冒烟启动脚本（第 1 步）
# 铁律：game/ 只读——先复制游戏目录到 runtime/ 可写副本，再在副本内运行。
set -u
ROOT=/home/ou/Projects/postal_rebuilt
SRC="$ROOT/game/POSTAL 2"
RUN="$ROOT/runtime"
G="$RUN/gamecopy"
LOG="$RUN/logs"
mkdir -p "$LOG"
if [ ! -d "$G/System" ]; then
  echo "[launch] copying game to runtime/gamecopy (first run) ..."
  cp -a "$SRC" "$G"
fi
export DISPLAY=:0
export SDL_AUDIODRIVER=alsa
export SDL_VIDEODRIVER=x11
unset STEAM_COMPAT_DATA_PATH
cd "$G/System" || exit 1
echo "[launch] cwd=$PWD"
echo "[launch] starting $(date -Is)"
exec ./postal2-bin "$@"
```

## 附录 B：关键证据文件清单

| 文件 | 内容 | 等级 |
|---|---|---|
| `runtime/evidence/smoke1_x11_fail.log` | 第 1 次启动原始报错（无 DISPLAY） | 实测 |
| `runtime/evidence/smoke2_x11_fail.log` | 第 2 次启动原始报错（有 DISPLAY，仍 x11 not available） | 实测 |
| `runtime/logs/smoke_stdout.log` / `smoke2_stdout.log` | 同上（logs/ 与 evidence/ 双份） | 实测 |
| `runtime/launch_game.sh` | 启动脚本（副本策略 + 环境变量） | 实测 |

## 附录 C：未验证项清单（诚实声明）

- `ReadToken: Bad quoted string` 警告的确切来源（ini 解析期，未深查）。
- 成功运行后配置/存档的**实际**落点（游戏未走到写入阶段）。
- §3 全部 10 项验证目标（游戏跑不起来，**均未实测**，可测性为推断）。
- i386 库补救路径 A–E 的**实际可行性**（未尝试安装/拷贝，仅静态分析仓库可用性）。
- 游戏自带 `libsteam_api.so` 在无 Steam 客户端下的行为（未走到该阶段）。

---

**报告结束。** 卡点已坐实、证据已留存、铁律已遵守、补救路径已列清——**等用户决策补救路径后再继续运行时验证。**
