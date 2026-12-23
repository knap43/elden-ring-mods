#!/usr/bin/env bash
# Play Elden Ring with every mod in this repo at once (mods/Combined), on its own save file.
#   ./play.sh          all mods
#   ./play.sh --dev    all mods plus the practice tool
exec "$(dirname "$0")/launch.sh" Combined "$@"
