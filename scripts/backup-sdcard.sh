#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 /path/to/sdcard [backup-root]" >&2
  exit 1
fi

SRC=$1
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
BACKUP_ROOT=${2:-"$ROOT/backups"}
MANIFEST_ROOT="$ROOT/manifests"
STAMP=$(date +%Y%m%d-%H%M%S)
SNAPSHOT="$BACKUP_ROOT/$STAMP"

if [[ ! -d "$SRC" ]]; then
  echo "ERROR: source '$SRC' tidak ada atau bukan folder mount." >&2
  exit 1
fi

if [[ -e "$SNAPSHOT" ]]; then
  echo "ERROR: snapshot '$SNAPSHOT' sudah ada." >&2
  exit 1
fi

mkdir -p "$SNAPSHOT" "$MANIFEST_ROOT"

if command -v rsync >/dev/null 2>&1; then
  rsync -aH --numeric-ids --info=progress2 "$SRC/" "$SNAPSHOT/"
else
  cp -a "$SRC/." "$SNAPSHOT/"
fi

(
  cd "$SNAPSHOT"
  find . -type f -print0 | LC_ALL=C sort -z | xargs -0 -r sha256sum
) > "$MANIFEST_ROOT/$STAMP.sha256"

echo
echo "Backup:   $SNAPSHOT"
echo "Manifest: $MANIFEST_ROOT/$STAMP.sha256"
echo "Verify:   ( cd '$SNAPSHOT' && sha256sum -c '$MANIFEST_ROOT/$STAMP.sha256' )"
