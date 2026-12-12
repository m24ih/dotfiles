#!/bin/bash
# ==============================================================================
# Asus ROG Strix Arion Harici SSD (/mnt/ROG_SSD) Otomatik Bağlama Kurulumu
# ==============================================================================
# x-systemd.automount yerine fstab + udev (ACTION=="add" -> mnt-ROG_SSD.mount)
# kullanarak hem USB takıldığında otomatik bağlanma hem de KDE/udisks2
# üzerinden geri bağlanma döngüsü olmadan tek tıkla "Güvenle Çıkar" sağlar.

set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "Hata: Bu betik root yetkisi gerektirir. Lütfen 'sudo' ile çalıştırın."
  exit 1
fi

UUID="c8a0219c-47a8-4291-b6a8-71ccef1768b1"
MOUNT_POINT="/mnt/ROG_SSD"
FSTAB_LINE="UUID=${UUID} ${MOUNT_POINT} ext4 defaults,noatime,nofail,x-systemd.device-timeout=2s,users,exec,commit=2,x-gvfs-show 0 0"
RULE_FILE="/etc/udev/rules.d/99-rog-ssd-automount.rules"
RULE_LINE='ACTION=="add", SUBSYSTEM=="block", ENV{ID_FS_UUID}=="c8a0219c-47a8-4291-b6a8-71ccef1768b1", TAG+="systemd", ENV{SYSTEMD_WANTS}+="mnt-ROG_SSD.mount"'

echo ":: ROG SSD (/mnt/ROG_SSD) fstab ve udev yapılandırması..."

mkdir -p "$MOUNT_POINT"

BACKUP_FILE="/etc/fstab.bak-$(date +%Y%m%d-%H%M%S)"
cp /etc/fstab "$BACKUP_FILE"
echo "-> /etc/fstab yedeklendi: $BACKUP_FILE"

if grep -qE "^UUID=${UUID}[[:space:]]" /etc/fstab; then
  sed -i "s|^UUID=${UUID}[[:space:]].*|${FSTAB_LINE}|" /etc/fstab
  echo "-> /etc/fstab içindeki mevcut ROG_SSD satırı güncellendi."
else
  printf "\n%s\n" "$FSTAB_LINE" >> /etc/fstab
  echo "-> /etc/fstab sonuna ROG_SSD satırı eklendi."
fi

cat > "$RULE_FILE" <<EOF
# Asus ROG Strix Arion (/mnt/ROG_SSD) takıldığında systemd mount tetiklemesi
${RULE_LINE}
EOF
echo "-> Udev kuralı yazıldı: $RULE_FILE"

systemctl daemon-reload
udevadm control --reload-rules

echo "✅ ROG SSD otomatik bağlama ve güvenli çıkarma kurulumu tamamlandı."
