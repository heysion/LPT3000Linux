#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"
chmod +x LPT3000Linux 2>/dev/null
if ! ls -l /dev/ttyUSB* /dev/ttyACM* 2>/dev/null | grep -q "rw.*$(whoami)\|rw-rw"; then
    echo "[提示] 若无法连接设备，请加入 dialout 组: sudo usermod -aG dialout $USER"
fi
if pgrep -x ModemManager >/dev/null 2>&1; then
    echo "[提示] 检测到 ModemManager，若握手失败请运行 ./install.sh"
fi
exec ./LPT3000Linux "$@"
