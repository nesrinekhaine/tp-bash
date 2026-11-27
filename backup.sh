#!/bin/bash
set -Eeuo pipefail
SOURCE_DIR="${1:-$HOME/tp-bash/data}"
BACKUP_DIR="${2:-$HOME/tp-bash/backups}"
if [ ! -d "$SOURCE_DIR" ]; then echo "Erreur : dossier introuvable" >&2; exit 1; fi
mkdir -p "$BACKUP_DIR"
ARCHIVE="$BACKUP_DIR/backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
for d in "$SOURCE_DIR"; do tar -czf "$ARCHIVE" -C "$(dirname "$d")" "$(basename "$d")"; done
find "$BACKUP_DIR" -name "backup_*.tar.gz" -type f -mtime +7 -exec rm -f {} +
echo "Sauvegarde OK : $ARCHIVE"
