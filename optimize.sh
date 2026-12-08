#!/bin/bash
# Оптимизация для старого железа (TVBox / Acer TravelMate)

set -e
echo "=== Оптимизация TVBox ==="

# TLP
sudo systemctl mask power-profiles-daemon.service 2>/dev/null || true
sudo systemctl enable --now tlp 2>/dev/null || true

# zram
sudo apt install -y systemd-zram-generator 2>/dev/null || true
cat << 'EOF' | sudo tee /etc/systemd/zram-generator.conf > /dev/null
[zram0]
zram-size = min(ram / 2, 4096)
compression-algorithm = zstd
swap-priority = 100
EOF

# swappiness
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-swappiness.conf > /dev/null
echo 'vm.vfs_cache_pressure=50' | sudo tee -a /etc/sysctl.d/99-swappiness.conf > /dev/null

# Отключить ненужные сервисы
for svc in cups avahi-daemon; do
  sudo systemctl disable --now $svc 2>/dev/null || true
done
# Bluetooth оставляем включённым
sudo systemctl enable --now bluetooth 2>/dev/null || true

# Intel graphics tweaks (для старых i915)
echo 'options i915 enable_guc=0' | sudo tee /etc/modprobe.d/i915.conf > /dev/null || true

echo "Оптимизация применена. Перезагрузись для полного эффекта."
