#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.local/bin" "$HOME/.config/autostart"

ln -sfn "$REPO_DIR/paseo-tray" "$HOME/.local/bin/paseo-tray"
sed "s|@HOME@|$HOME|g" "$REPO_DIR/paseo-tray.desktop.in" > "$HOME/.config/autostart/paseo-tray.desktop"

echo "Installed:"
echo "  $HOME/.local/bin/paseo-tray -> $REPO_DIR/paseo-tray"
echo "  $HOME/.config/autostart/paseo-tray.desktop"
