#!/bin/bash
# Оптимизация для старого железа (TVBox)

set -e
echo "=== Оптимизация TVBox ==="

# TLP
sudo systemctl mask power-profiles-daemon.service 2>/dev/null || true
sudo systemctl enable --now tlp

# zram
sudo apt install -y systemd-zram-generator 2>/dev/null || true
echo -e "[zram0]\nzram-size = min(ram / 2, 4096)\ncompression-algorithm = zstd\nswap-priority = 100" | sudo tee /etc/systemd/zram-generator.conf > /dev/null

# swappiness
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-swappiness.conf > /dev/null
sudo sysctl -p /etc/sysctl.d/99-swappiness.conf 2>/dev/null || true

# Отключить ненужные сервисы
sudo systemctl disable --now cups 2>/dev/null || true
sudo systemctl disable --now avahi-daemon 2>/dev/null || true

echo "Оптимизация применена. Перезагрузись для полного эффекта."
