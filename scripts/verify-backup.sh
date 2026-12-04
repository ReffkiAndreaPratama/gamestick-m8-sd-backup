#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 backups/<STAMP> [manifest.sha256]" >&2
  exit 1
fi

SNAPSHOT=$1
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
STAMP=$(basename "$SNAPSHOT")
MANIFEST=${2:-"$ROOT/manifests/$STAMP.sha256"}

if [[ ! -d "$SNAPSHOT" ]]; then
  echo "ERROR: snapshot '$SNAPSHOT' tidak ada." >&2
  exit 1
fi

if [[ ! -f "$MANIFEST" ]]; then
  echo "ERROR: manifest '$MANIFEST' tidak ada." >&2
  exit 1
fi

(
  cd "$SNAPSHOT"
  sha256sum -c "$MANIFEST"
)
