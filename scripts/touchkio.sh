#!/usr/bin/env bash
set -euo pipefail

echo "=== ClockOS: TouchKio ==="

if ! command -v wget >/dev/null 2>&1; then
  echo "wget is required. Install it with: sudo apt install wget"
  exit 1
fi

tmp_script="$(mktemp)"
trap 'rm -f "$tmp_script"' EXIT

wget -qO "$tmp_script" https://raw.githubusercontent.com/leukipp/touchkio/main/install.sh
bash "$tmp_script" update

echo "TouchKio update complete."
