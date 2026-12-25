#!/usr/bin/env bash
# Animasi panel storyboard jadi scene video TANPA API key.
# Usage: storyboard-to-scenes.sh <storyboard.png> <out-dir> [panels] [seconds-per-panel]
set -euo pipefail
IMG="${1:?storyboard}"; OUT="${2:?out}"; PANELS="${3:-5}"; SEC="${4:-8}"
mkdir -p "$OUT"
W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$IMG")
H=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$IMG")
PW=$((W/PANELS))
for i in $(seq 1 "$PANELS"); do
  X=$(((i-1)*PW)); printf -v n "%02d" "$i"
  ffmpeg -y -v error -loop 1 -i "$IMG" -vf "crop=$PW:$H:$X:0,scale=1440:2560:force_original_aspect_ratio=increase,crop=720:1280,zoompan=z='min(zoom+0.0015,1.25)':d=$((SEC*24)):s=720x1280:fps=24" -t "$SEC" -c:v libx264 -preset ultrafast -pix_fmt yuv420p "$OUT/clip$n.mp4"
  echo "clip$n.mp4"
done
