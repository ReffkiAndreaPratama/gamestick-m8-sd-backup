#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 /dev/sdX [output.img]" >&2
  echo "Peringatan: pilih block device kartu SD, bukan disk sistem." >&2
  exit 1
fi

SRC=$1
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
STAMP=$(date +%Y%m%d-%H%M%S)
OUT=${2:-"$ROOT/images/sdcard-$STAMP.img"}

if [[ ! -b "$SRC" ]]; then
  echo "ERROR: '$SRC' bukan block device. Untuk raw image, pakai /dev/sdX, bukan folder mount." >&2
  exit 1
fi

if [[ -e "$OUT" ]]; then
  echo "ERROR: output '$OUT' sudah ada; tidak menimpa." >&2
  exit 1
fi

if command -v lsblk >/dev/null 2>&1; then
  if lsblk -nr -o MOUNTPOINT "$SRC" 2>/dev/null | grep -q '[^[:space:]]'; then
    echo "ERROR: ada partisi dari '$SRC' yang masih mounted. Unmount dulu." >&2
    exit 1
  fi
fi

mkdir -p "$(dirname "$OUT")"

echo "Membuat raw image: $SRC -> $OUT"
echo "Pastikan '$SRC' adalah kartu SD yang benar dan sudah unmounted."

sudo dd if="$SRC" of="$OUT" bs=4M status=progress conv=sync
sync

echo
echo "Image:  $OUT"
echo "Verify against source if source is still available:"
echo "  sudo cmp '$SRC' '$OUT'"
