#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/calderwong/Documents/Codex/2026-05-25/can-you-grab-my-1-amazon/hapa_second_brain"
SOURCE="$ROOT/launch_hapa_second_brain_desktop.command"
TARGET="$HOME/Desktop/Launch Hapa Second Brain.command"

install -m 755 "$SOURCE" "$TARGET"
echo "Created launcher: $TARGET"
