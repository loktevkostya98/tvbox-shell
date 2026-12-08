#!/bin/bash
# Простой загрузочный сплэш
if command -v feh >/dev/null; then
    [ -f ~/.config/tvbox/splash.jpg ] && feh --fullscreen --hide-pointer ~/.config/tvbox/splash.jpg &
    sleep 3
    killall feh 2>/dev/null || true
else
    clear
    echo -e "\n\n\n\t\t\tTVBox Shell\n\t\tЗагрузка...\n"
    sleep 2
fi
