#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/MagicMirror"
URL="https://github.com/MagicMirrorOrg/MagicMirror.git"

echo "=== ClockOS: MagicMirror ==="

if [ ! -d "$DIR/.git" ]; then
  echo "MagicMirror was not found. Cloning it..."
  git clone "$URL" "$DIR"
  cd "$DIR"
  npm run install-mm
  echo "MagicMirror installed. Starting its user service if it is enabled..."
  if systemctl --user is-enabled --quiet magicmirror.service 2>/dev/null; then
    systemctl --user restart magicmirror.service
  fi
  exit 0
fi

cd "$DIR"

stash_created=0
if [ -n "$(git status --porcelain)" ]; then
  echo "Saving local MagicMirror changes before updating..."
  git stash push --include-untracked -m "ClockOS automatic update"
  stash_created=1
fi

git pull --ff-only

echo "Installing MagicMirror production dependencies..."
npm run install-mm

if [ "$stash_created" -eq 1 ]; then
  echo "Restoring local MagicMirror changes..."
  if ! git stash pop; then
    echo "WARNING: Git could not automatically restore your local changes."
    echo "Your saved changes are still in git stash. Do not run git stash drop."
    exit 1
  fi
fi

echo "Restarting MagicMirror user service if it is running..."
if systemctl --user is-active --quiet magicmirror.service 2>/dev/null; then
  systemctl --user restart magicmirror.service
else
  echo "magicmirror.service is not running; leaving it stopped."
fi

echo "MagicMirror update complete."
