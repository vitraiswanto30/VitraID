#!/usr/bin/env bash
# Generate AI clips for a production package via an external video API.
# Usage: generate-clips.sh <channel> <project>
# Requires VIDEO_API_KEY (and provider-specific VIDEO_API_URL) secrets.
# Muse remains the default clip source; this is the GitHub path once a
# provider key is configured. Minimum 720HD, no text inside clips.
set -euo pipefail
CHANNEL="$1"; PROJECT="$2"
if [ -z "${VIDEO_API_KEY:-}" ]; then
  echo "STOP: VIDEO_API_KEY secret is not configured."
  echo "Add it in GitHub Settings > Secrets and variables > Actions,"
  echo "or generate clips in Muse and assemble here instead."
  exit 1
fi
mkdir -p out/clips
echo "Provider call goes here for $CHANNEL/$PROJECT (prompts in production/$PROJECT/)."
echo "Implement per provider docs: submit prompt + character reference,"
echo "poll until ready, download MP4 >=720HD to out/clips/clipNN.mp4,"
echo "then frame-check before assembly."
