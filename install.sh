#!/bin/bash
# TVBox Shell — полная установка оболочки одной командой
# Для минимального Debian / Ubuntu

set -e

echo "=== TVBox Shell: полная установка ==="

# Базовые пакеты + драйвера + медиа
sudo apt update
sudo apt install -y \
    python3 python3-gi python3-gi-cairo gir1.2-gtk-4.0 \
    firefox-esr vlc mpv thunar openbox lightdm \
    bluez blueman pavucontrol pipewire pipewire-pulse \
    firmware-linux firmware-linux-nonfree \
    intel-microcode \
    xserver-xorg-video-intel \
    mesa-utils mesa-vulkan-drivers \
    tlp tlp-rdw \
    curl wget ca-certificates \
    network-manager \
    pulseaudio-utils

# Лаунчер
sudo curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/tvbox \
    -o /usr/local/bin/tvbox
sudo chmod +x /usr/local/bin/tvbox

# Оптимизация
sudo systemctl mask power-profiles-daemon.service 2>/dev/null || true
sudo systemctl enable --now tlp
sudo systemctl enable --now bluetooth

# zram
if ! dpkg -l | grep -q systemd-zram-generator; then
    sudo apt install -y systemd-zram-generator || true
fi
echo -e "[zram0]\nzram-size = min(ram / 2, 4096)\ncompression-algorithm = zstd\nswap-priority = 100" | sudo tee /etc/systemd/zram-generator.conf > /dev/null
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-swappiness.conf > /dev/null

# Автозапуск оболочки
mkdir -p ~/.config/openbox
cat > ~/.config/openbox/autostart << 'EOF'
# TVBox Shell autostart
tvbox &
EOF

# xinitrc
cat > ~/.xinitrc << 'EOF'
exec openbox-session
EOF

# LightDM autologin (если есть)
if [ -f /etc/lightdm/lightdm.conf ]; then
    USERNAME=$(whoami)
    sudo sed -i "s/^#*autologin-user=.*/autologin-user=$USERNAME/" /etc/lightdm/lightdm.conf 2>/dev/null || true
    sudo sed -i "s/^#*autologin-session=.*/autologin-session=openbox/" /etc/lightdm/lightdm.conf 2>/dev/null || true
    # Добавить если нет
    if ! grep -q "autologin-user" /etc/lightdm/lightdm.conf; then
        echo -e "\n[Seat:*]\nautologin-user=$USERNAME\nautologin-session=openbox" | sudo tee -a /etc/lightdm/lightdm.conf > /dev/null
    fi
fi

echo ""
echo "=== Готово ==="
echo "Перезагрузись — стартует оболочка TVBox."
echo "Если автологин не сработал — настрой вручную /etc/lightdm/lightdm.conf"
