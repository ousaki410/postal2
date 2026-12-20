#!/bin/bash
# 运行时验证冒烟启动脚本（第 1 步）
# 铁律：game/ 只读——先复制游戏目录到 runtime/ 可写副本，再在副本内运行。
# 日志/截图/存档落点全部收敛在 runtime/ 下。
set -u
ROOT=/home/ou/Projects/postal_rebuilt
SRC="$ROOT/game/POSTAL 2"
RUN="$ROOT/runtime"
G="$RUN/gamecopy"
LOG="$RUN/logs"
mkdir -p "$LOG"

# 1) 复制游戏到可写副本（若不存在）
if [ ! -d "$G/System" ]; then
  echo "[launch] copying game to runtime/gamecopy (first run) ..."
  cp -a "$SRC" "$G"
fi

# 2) 环境变量：显示走 X11（必须显式给 DISPLAY，nohup 不继承），音频走 ALSA fallback（无 PulseAudio 服务）
export DISPLAY=:0
export SDL_AUDIODRIVER=alsa
export SDL_VIDEODRIVER=x11
unset STEAM_COMPAT_DATA_PATH

cd "$G/System" || exit 1
echo "[launch] cwd=$PWD"
echo "[launch] starting $(date -Is)"
exec ./postal2-bin "$@"
