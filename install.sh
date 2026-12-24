#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "================================"
echo "       ClockOS Installer"
echo "================================"

if [ -f "$ROOT/deps/system.txt" ]; then
  echo "Installing system dependencies..."
  sudo apt-get update
  grep -Ev '^[[:space:]]*(#|$)' "$ROOT/deps/system.txt" | xargs -r sudo apt-get install -y
fi

"$ROOT/scripts/touchkio.sh"
"$ROOT/scripts/magicmirror.sh"
"$ROOT/scripts/linux-voice-assistant.sh"

echo "ClockOS installation complete."
