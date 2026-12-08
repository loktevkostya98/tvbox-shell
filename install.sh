#!/bin/bash
# One-line install for TVBox Shell
set -e

echo "=== Installing TVBox Shell ==="

sudo apt update
sudo apt install -y python3 python3-gi python3-gi-cairo gir1.2-gtk-4.0 \
    firefox-esr vlc thunar openbox lightdm bluez blueman pavucontrol mpv curl

# Download launcher
sudo curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/tvbox \
    -o /usr/local/bin/tvbox
sudo chmod +x /usr/local/bin/tvbox

# Autostart
mkdir -p ~/.config/openbox
echo "tvbox &" > ~/.config/openbox/autostart

echo ""
echo "Done!"
echo "Configure autologin in /etc/lightdm/lightdm.conf if needed."
echo "Then reboot."
