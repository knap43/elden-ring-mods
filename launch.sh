#!/usr/bin/env bash
# Launch Elden Ring with one mod from this repo, through me3 under umu.
#   ./launch.sh HearthOfAsh
# Override paths with ME3_EXE and ER_EXE (ER_EXE as a Windows path; Z: is /).
set -euo pipefail
cd "$(dirname "$0")"

MOD="${1:?usage: ./launch.sh <ModName>}"
PROFILE="mods/$MOD/$(ls "mods/$MOD" | grep -m1 '\.me3$')"
ME3_EXE="${ME3_EXE:-$HOME/Downloads/nexus-convergence/ConvergenceER/me3/Windows/me3.exe}"
ER_EXE="${ER_EXE:-Z:${HOME//\//\\}\\Games\\Windows\\Elden Ring\\Game\\eldenring.exe}"

exec umu-run "$ME3_EXE" launch -g eldenring -e "$ER_EXE" -p "$PROFILE" --skip-steam-init
