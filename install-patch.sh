#!/bin/bash
set -e
cd "$(dirname "$0")"
echo "Installing Wall OS 1.5 Patch..."
sudo cp -a usr/. /usr/
echo "Siap. Log out dan log in semula untuk nampak perubahan."
systemctl --user daemon-reload
systemctl --user enable --now wall-update.timer
mkdir -p "$HOME/.local/share"
git rev-parse HEAD > "$HOME/.local/share/wall-os-patch-version" 2>/dev/null || true
