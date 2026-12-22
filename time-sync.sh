
#!/bin/bash

# Plesk Automatic Time Synchronization
# AlmaLinux / Rocky Linux / CentOS / Ubuntu / Debian

set -e

if [[ $EUID -ne 0 ]]; then
    echo "HATA: Bu script root olarak çalıştırılmalıdır."
    exit 1
fi

echo "======================================"
echo " Plesk Automatic Time Synchronization"
echo "======================================"

# Saat dilimi
timedatectl set-timezone Europe/Istanbul

# İşletim sistemi tespiti
source /etc/os-release

echo "[1/5] İşletim sistemi: $PRETTY_NAME"

# Chrony kurulumu
echo "[2/5] Chrony kuruluyor..."

if command -v dnf >/dev/null 2>&1; then
    dnf install -y chrony
elif command -v yum >/dev/null 2>&1; then
    yum install -y chrony
elif command -v apt-get >/dev/null 2>&1; then
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install -y chrony
else
    echo "Desteklenmeyen paket yöneticisi!"
    exit 1
fi

# NTP ayarları
echo "[3/5] NTP sunucuları ayarlanıyor..."

cp -a /etc/chrony.conf "/etc/chrony.conf.backup.$(date +%s)" 2>/dev/null || true

cat > /etc/chrony.conf <<'EOF'
pool 0.tr.pool.ntp.org iburst
pool 1.tr.pool.ntp.org iburst
pool 2.tr.pool.ntp.org iburst
pool 3.tr.pool.ntp.org iburst

driftfile /var/lib/chrony/drift
makestep 1.0 3
rtcsync
EOF

# Servis adı dağıtıma göre
if systemctl list-unit-files | grep -q '^chronyd.service'; then
    SERVICE="chronyd"
else
    SERVICE="chrony"
fi

echo "[4/5] Chrony servisi etkinleştiriliyor..."

systemctl disable --now systemd-timesyncd 2>/dev/null || true
systemctl enable --now "$SERVICE"
systemctl restart "$SERVICE"

# İlk senkronizasyon için bekle
chronyc online 2>/dev/null || true
chronyc makestep 2>/dev/null || true

echo "[5/5] Kontrol ediliyor..."

sleep 2

echo ""
echo "========== SAAT BİLGİSİ =========="
timedatectl status

echo ""
echo "========== NTP KAYNAKLARI =========="
chronyc sources -v

echo ""
echo "========== CHRONY DURUMU =========="
chronyc tracking

echo ""
echo "======================================"
echo " Kurulum tamamlandı!"
echo " Saat dilimi: Europe/Istanbul"
echo " NTP: Aktif"
echo "======================================"
