#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="${HAPA_SECOND_BRAIN_ROOT:-$(cd "$SCRIPT_DIR/.." && pwd)}"
SOURCE="$ROOT/launch_hapa_second_brain_desktop.command"
TARGET="${HAPA_SECOND_BRAIN_DESKTOP_LAUNCHER:-$HOME/Desktop/Launch Hapa Second Brain.command}"

install -m 755 "$SOURCE" "$TARGET"
echo "Created launcher: $TARGET"
