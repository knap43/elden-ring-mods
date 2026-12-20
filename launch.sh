#!/usr/bin/env bash
# Launch Elden Ring with one mod from this repo, through me3 under umu.
#   ./launch.sh HearthOfAsh
# Override paths with ME3_EXE and ER_EXE (ER_EXE as a Windows path; Z: is /).
# Without ME3_EXE, me3 is looked for in ~/Games/Windows/Tools/me3, then in Convergence.
set -euo pipefail
cd "$(dirname "$0")"

MOD="${1:?usage: ./launch.sh <ModName>}"
PROFILE="mods/$MOD/$(ls "mods/$MOD" | grep -m1 '\.me3$')"
ER_EXE="${ER_EXE:-Z:${HOME//\//\\}\\Games\\Windows\\Elden Ring\\Game\\eldenring.exe}"

# me3: ME3_EXE if set, else the first copy found here
if [[ -z "${ME3_EXE:-}" ]]; then
    for c in "$HOME/Games/Windows/Tools/me3/me3.exe" \
             "$HOME/Games/nexus-convergence/ConvergenceER/me3/Windows/me3.exe" \
             "$HOME/Downloads/nexus-convergence/ConvergenceER/me3/Windows/me3.exe"; do
        [[ -f "$c" ]] && { ME3_EXE="$c"; break; }
    done
fi
[[ -f "${ME3_EXE:-}" ]] || { echo "me3.exe not found; set ME3_EXE to its path" >&2; exit 1; }

exec umu-run "$ME3_EXE" launch -g eldenring -e "$ER_EXE" -p "$PROFILE" --skip-steam-init
