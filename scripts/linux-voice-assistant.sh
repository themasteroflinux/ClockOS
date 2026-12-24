#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/linux-voice-assistant"
URL="https://github.com/OHF-Voice/linux-voice-assistant.git"
VENV="$DIR/.venv"

echo "=== ClockOS: Linux Voice Assistant ==="

if [ ! -d "$DIR/.git" ]; then
  echo "Linux Voice Assistant was not found. Cloning it..."
  git clone "$URL" "$DIR"
fi

cd "$DIR"

if [ -n "$(git status --porcelain)" ]; then
  echo "LVA has local changes. Stopping to protect them."
  echo "Review them with: git -C \"$DIR\" status"
  exit 1
fi

git pull --ff-only

if [ ! -x "$VENV/bin/python" ]; then
  echo "Creating LVA virtual environment..."
  python3 -m venv "$VENV"
fi

echo "Installing LVA into its existing virtual environment..."
"$VENV/bin/python" -m pip install --upgrade pip
"$VENV/bin/python" -m pip install --upgrade -e .

echo "Restarting Linux Voice Assistant user service if it is running..."
if systemctl --user is-active --quiet nabu.service 2>/dev/null; then
  systemctl --user restart nabu.service
else
  echo "nabu.service is not running; leaving it stopped."
fi

echo "Linux Voice Assistant update complete."
