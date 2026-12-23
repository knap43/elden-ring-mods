#!/usr/bin/env bash
# Play Convergence with BossMusicOnly, PeacefulFauna, ShoulderCam and Better Camera, on Convergence's save.
#   ./play-convergence.sh          the mods
#   ./play-convergence.sh --dev    plus the practice tool
set -euo pipefail
cd "$(dirname "$0")"
mods/CombinedConvergence/setup.sh
exec ./launch.sh CombinedConvergence "$@"
