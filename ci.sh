#!/bin/bash
set -Eeuo pipefail
REPO_URL="${1:-}"
WORK_DIR="${2:-$HOME/tp-bash/ci_workspace}"
LOG_FILE="${3:-$HOME/tp-bash/ci.log}"
log_msg() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"; }
if [ -z "$REPO_URL" ]; then log_msg "Erreur : URL manquante"; exit 1; fi
mkdir -p "$WORK_DIR"
DEST="$WORK_DIR/$(basename "$REPO_URL" .git)"
if [ -d "$DEST/.git" ]; then git -C "$DEST" pull --ff-only; else git clone "$REPO_URL" "$DEST"; fi
run_tests() { [ -f "$DEST/README.md" ] || [ -f "$DEST/app.py" ]; }
if run_tests; then log_msg "CI OK"; exit 0; else log_msg "CI ECHEC"; exit 1; fi
