#!/bin/bash
set -e
INSTALL_DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
UDEV_RULE_FILE="/etc/udev/rules.d/99-ch343-mm-ignore.rules"
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
G='\033[0;32m'; Y='\033[1;33m'; NC='\033[0m'
info() { echo -e "${G}[✓]${NC} $1"; }
warn() { echo -e "${Y}[!]${NC} $1"; }

echo "================ LPT3000 安装程序 ================"
echo ">>> 1/4 设置可执行权限..."
chmod +x "$INSTALL_DIR/LPT3000Linux" 2>/dev/null && info "LPT3000Linux 可执行"
chmod +x "$INSTALL_DIR/run.sh" 2>/dev/null && info "run.sh 可执行"
find "$INSTALL_DIR" -maxdepth 1 -name "*.so" -exec chmod +x {} \; 2>/dev/null
info "本地库权限已设置"

echo ">>> 2/4 检查 dialout 串口访问组..."
USER_="${USER:-$(whoami)}"
if groups "$USER_" 2>/dev/null | grep -qw "dialout"; then info "用户 $USER_ 已在 dialout 组"
else
    warn "不在 dialout 组，正在添加..."; $SUDO usermod -aG dialout "$USER_"; info "已添加"; warn "需重新登录生效"
fi

echo ">>> 3/4 安装 udev 规则..."
if [ -f "$UDEV_RULE_FILE" ] && grep -q "1a86" "$UDEV_RULE_FILE" 2>/dev/null; then info "已存在"
else
    $SUDO tee "$UDEV_RULE_FILE" >/dev/null <<'EOF'
SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", ENV{ID_MM_DEVICE_IGNORE}="1"
SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", ENV{ID_MM_INTERFACE_POLLABLE}="0"
SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", GROUP="dialout", MODE="0666"
EOF
    info "已写入 udev 规则"
fi
$SUDO udevadm control --reload-rules 2>/dev/null; $SUDO udevadm trigger --subsystem-match=tty 2>/dev/null; info "udev 已重载"

echo ">>> 4/4 创建桌面快捷方式..."
D="${XDG_DESKTOP_DIR:-}"; [ -z "$D" ] || [ ! -d "$D" ] && { [ -d "$HOME/Desktop" ] && D="$HOME/Desktop" || { [ -d "$HOME/桌面" ] && D="$HOME/桌面" || D="$HOME"; }; }
F="$D/LPT3000.desktop"
cat > "$F" <<EOF
[Desktop Entry]
Type=Application
Name=LPT3000
Name[zh_CN]=LPT3000 低功耗测试系统
Comment=LPT3000 电流电压数据采集分析
Exec="$INSTALL_DIR/run.sh"
Path=$INSTALL_DIR
Icon=utilities-system-monitor
Terminal=false
Categories=Development;Science;
StartupNotify=true
EOF
chmod +x "$F"; info "桌面快捷方式: $F"
echo "================ 安装完成 ================"
warn "若刚添加 dialout 组请重新登录; 若设备已连接请拔插一次USB"
