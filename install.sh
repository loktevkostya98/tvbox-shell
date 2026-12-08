#!/bin/bash
# TVBox Shell — полная установка оболочки одной командой
# Для минимального Debian 13 / Ubuntu на старом железе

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
    yt-dlp \
    xscreensaver || true

# Лаунчер
sudo curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/tvbox \
    -o /usr/local/bin/tvbox
sudo chmod +x /usr/local/bin/tvbox

# YouTube helper (mpv + yt-dlp)
sudo tee /usr/local/bin/youtube-tv > /dev/null << 'EOF'
#!/bin/bash
# Лёгкий YouTube через mpv + yt-dlp
if [ -z "$1" ]; then
    firefox-esr --kiosk "https://youtube.com" &
else
    mpv --fs --ytdl-format="bestvideo[height<=720]+bestaudio/best[height<=720]" "$1"
fi
EOF
sudo chmod +x /usr/local/bin/youtube-tv

# IPTV playlist (бесплатные легальные каналы)
mkdir -p ~/.config/tvbox
echo "https://iptv-org.github.io/iptv/index.m3u" > ~/.config/tvbox/iptv.m3u
echo "https://iptv-org.github.io/iptv/countries/ru.m3u" >> ~/.config/tvbox/iptv.m3u

# Оптимизация
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/optimize.sh | bash || true

# Openbox
mkdir -p ~/.config/openbox
cat > ~/.config/openbox/autostart << 'EOF'
xset s off
xset -dpms
xset s noblank
tvbox &
EOF

curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/openbox-rc.xml \
    -o ~/.config/openbox/rc.xml 2>/dev/null || true

cat > ~/.xinitrc << 'EOF'
exec openbox-session
EOF

# Автологин
USERNAME=$(whoami)
sudo mkdir -p /etc/lightdm/lightdm.conf.d
echo "[Seat:*]
autologin-user=$USERNAME
autologin-session=openbox
user-session=openbox" | sudo tee /etc/lightdm/lightdm.conf.d/tvbox-autologin.conf > /dev/null

sudo systemctl enable --now lightdm || true
sudo systemctl enable --now bluetooth || true
sudo systemctl enable --now tlp || true

echo ""
echo "=== Установка завершена ==="
echo "Перезагрузись — стартует оболочка."
echo "YouTube: кнопка в лаунчере или youtube-tv"
echo "IPTV: плейлист в ~/.config/tvbox/iptv.m3u — открой в VLC/mpv"
