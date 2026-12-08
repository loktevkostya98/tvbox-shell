#!/bin/bash
# Обновление TVBox Shell из репозитория
set -e
echo "Обновление TVBox..."
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/tvbox -o /tmp/tvbox.new
sudo mv /tmp/tvbox.new /usr/local/bin/tvbox
sudo chmod +x /usr/local/bin/tvbox
echo "Готово. Перезапусти оболочку (или перезагрузись)."
