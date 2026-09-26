#!/usr/bin/env bash
# Renders every tape into ../. Requires vhs and a no-neck-pain.nvim checkout where `make deps` ran.
set -euo pipefail
cd "$(dirname "$0")"
export TAPES="$PWD" NNP_DIR="${NNP_DIR:-$HOME/Documents/no-neck-pain.nvim}"
for tape in ${@:-*.tape}; do
    [[ "$tape" == common.tape ]] && continue
    # the scratchpad tape saves into the notes, so each run starts from the committed version
    git checkout -q -- notes-*.md 2>/dev/null || true
    vhs "$tape"
done
rm -f ../.*.gif
