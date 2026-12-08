#!/bin/bash
# TVBox Shell — полная установка оболочки одной командой
# Для минимального Debian 13 / Ubuntu на старом железе (Acer TravelMate B113 и подобное)

set -e

echo "=== TVBox Shell: полная установка оболочки ==="

export DEBIAN_FRONTEND=noninteractive

sudo apt update
sudo apt install -y \
    python3 python3-gi python3-gi-cairo gir1.2-gtk-4.0 \
    firefox-esr vlc mpv thunar openbox lightdm \
    bluez blueman pavucontrol pipewire pipewire-pulse wireplumber \
    firmware-linux firmware-linux-nonfree firmware-misc-nonfree \
    intel-microcode \
    xserver-xorg-video-intel \
    i965-va-driver mesa-va-drivers mesa-utils \
    tlp tlp-rdw \
    curl wget ca-certificates \
    network-manager \
    alsa-utils \
    dbus-x11 \
    xscreensaver || true

# Лаунчер
sudo curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/tvbox \
    -o /usr/local/bin/tvbox
sudo chmod +x /usr/local/bin/tvbox

# Оптимизация сразу
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/optimize.sh | bash || true

# Openbox конфиг для чистой оболочки
mkdir -p ~/.config/openbox
cat > ~/.config/openbox/autostart << 'EOF'
# TVBox Shell
xset s off
xset -dpms
xset s noblank
tvbox &
EOF

# rc.xml минимальный (без декораций)
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/openbox-rc.xml \
    -o ~/.config/openbox/rc.xml 2>/dev/null || true

# xinitrc
cat > ~/.xinitrc << 'EOF'
exec openbox-session
EOF

# Автологин LightDM
USERNAME=$(whoami)
sudo mkdir -p /etc/lightdm/lightdm.conf.d
echo "[Seat:*]
autologin-user=$USERNAME
autologin-session=openbox
user-session=openbox" | sudo tee /etc/lightdm/lightdm.conf.d/tvbox-autologin.conf > /dev/null

# Включить сервисы
sudo systemctl enable --now lightdm || true
sudo systemctl enable --now bluetooth || true
sudo systemctl enable --now tlp || true

echo ""
echo "=== Установка завершена ==="
echo "Перезагрузись — стартует оболочка TVBox."
echo "Если что-то не так — запусти: startx"
