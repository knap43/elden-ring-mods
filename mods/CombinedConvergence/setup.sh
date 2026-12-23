#!/usr/bin/env bash
# Prepare the Convergence version locally. Nothing it creates is committed (Convergence's files are not ours to share):
#   tools/convergence  link to the Convergence install (ConvergenceER folder)
#   work/              Smithbox project holding the merged regulation.bin (Convergence's + our edits)
#   dist/              the single me3 package: links to every part of Convergence's mod folder except its
#                      regulation, plus a link to work/regulation.bin, so only one regulation.bin is ever loaded
# Safe to run again; play-convergence.sh runs it each time.
set -euo pipefail
cd "$(dirname "$0")"
ROOT=../..

if [[ ! -e $ROOT/tools/convergence ]]; then
    for c in "$HOME/Games/nexus-convergence/ConvergenceER" "$HOME/Downloads/nexus-convergence/ConvergenceER"; do
        [[ -d "$c/mod" ]] && { ln -s "$c" $ROOT/tools/convergence; break; }
    done
fi
CONV=$ROOT/tools/convergence
[[ -d $CONV/mod ]] || { echo "Convergence not found: link tools/convergence to its ConvergenceER folder" >&2; exit 1; }

mkdir -p dist work
for e in "$CONV"/mod/*; do
    n=$(basename "$e")
    [[ $n == regulation.bin ]] && continue
    ln -sfn "../../../tools/convergence/mod/$n" "dist/$n"
done
ln -sfn ../work/regulation.bin dist/regulation.bin

ver=$(tr -d '\r\n' < "$CONV/version.txt" 2>/dev/null || echo unknown)
if [[ ! -f work/regulation.bin ]]; then
    cp "$CONV/mod/regulation.bin" work/regulation.bin
    echo "$ver" > work/convergence-version
    echo "work/regulation.bin is a fresh copy of Convergence's: apply our edits in Smithbox (see README) before playing." >&2
elif [[ "$(cat work/convergence-version 2>/dev/null)" != "$ver" ]]; then
    echo "Convergence is now $ver, but the merged regulation was built on $(cat work/convergence-version 2>/dev/null)." >&2
    echo "Rebuild it: delete work/regulation.bin, run this again, and redo the Smithbox edits (see README)." >&2
fi
