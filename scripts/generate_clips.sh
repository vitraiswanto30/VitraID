#!/usr/bin/env bash
# Wrapper dipanggil workflow: generate_clips.sh <channel> <project>
set -euo pipefail
CHANNEL="${1:?channel}"; PROJECT="${2:?project}"
case "$CHANNEL" in
  vitra-id) ASPECT="9:16"; DIR="production/vitra-id/$PROJECT";;
  the-real-side) ASPECT="9:16"; DIR="production/the-real-side/$PROJECT";;
  *) echo "::error::channel tidak dikenal: $CHANNEL"; exit 1;;
esac
PROMPTS="$DIR/clip-prompts.txt"
[ -f "$PROMPTS" ] || { echo "::error::Tidak ada $PROMPTS"; exit 1; }
bash scripts/generate-clips.sh "$PROMPTS" "out/$CHANNEL-$PROJECT" "$ASPECT"
