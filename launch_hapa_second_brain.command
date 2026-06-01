#!/bin/zsh
set -euo pipefail

SCRIPT_DIR="${0:A:h}"
APP_DIR="${HAPA_SECOND_BRAIN_ROOT:-$SCRIPT_DIR}"
cd "$APP_DIR"
python3 second_brain.py serve --host "${HAPA_SECOND_BRAIN_HOST:-127.0.0.1}" --port "${HAPA_SECOND_BRAIN_PORT:-8788}"
