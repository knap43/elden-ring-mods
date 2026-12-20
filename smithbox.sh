#!/usr/bin/env bash
# Open Smithbox under umu, in the same prefix as the game (so close the game first).
# Override the install folder with SMITHBOX_DIR.
set -euo pipefail
DIR="${SMITHBOX_DIR:-$HOME/Games/Windows/Tools/Smithbox}"
if pgrep -f 'eldenring\.exe' >/dev/null; then
    echo "Elden Ring is running: close it first, both use the same prefix" >&2; exit 1
fi
cd "$DIR"
exec umu-run Smithbox.Vulkan.exe
