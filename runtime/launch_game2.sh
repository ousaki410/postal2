#!/bin/bash
# 运行时验证第 2 步冒烟启动脚本（路径 C：i386 库塞副本 + LD_LIBRARY_PATH）
# 铁律：game/ 只读——一切在 runtime/gamecopy 副本上做；LD_LIBRARY_PATH 指向副本内 i386libs，不动主机。
set -u
ROOT=/home/ou/Projects/postal_rebuilt
RUN="$ROOT/runtime"
G="$RUN/gamecopy"
LOG="$RUN/logs"
mkdir -p "$LOG"

if [ ! -d "$G/System" ]; then
  echo "[launch] gamecopy missing — run prep script first" >&2
  exit 1
fi

# 显示：X11（nohup 不继承，必须显式）
export DISPLAY=:0
# 音频：ALSA fallback（无 PulseAudio 服务）；SDL 会试 pulse 再 fallback alsa
export SDL_AUDIODRIVER=alsa
export SDL_VIDEODRIVER=x11
# 路径 C 核心：把副本内 i386libs 提到 LD_LIBRARY_PATH 最前，让游戏自带 32 位 SDL2 dlopen 到这些库
export LD_LIBRARY_PATH="$G/System/i386libs:$G/System${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
# Mesa DRI 驱动路径：显式指向副本内 dri（mesa 默认搜 /usr/lib/i386-linux-gnu/dri 等主机路径，那里是 64 位或空）
export LIBGL_DRIVERS_PATH="$G/System/i386libs/dri"
# ALSA：用副本内 asoundrc 把 default 指向 card1（不动主机 ~/.asoundrc）
export ALSA_CONFIG_PATH="$G/System/asoundrc"
unset STEAM_COMPAT_DATA_PATH

cd "$G/System" || exit 1
echo "[launch] cwd=$PWD"
echo "[launch] LD_LIBRARY_PATH=$LD_LIBRARY_PATH"
echo "[launch] starting $(date -Is)"
exec ./postal2-bin "$@"
