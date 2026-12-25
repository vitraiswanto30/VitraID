#!/usr/bin/env bash
# Assemble clips + narration into one master, minimum 720HD.
# Usage: assemble.sh <channel> <project> <vertical|landscape>
# Expects inputs in inputs/clips/clip01.mp4... and inputs/narration.mp3
# (and optional inputs/subs.ass). Language rule: vitra-id = Bahasa
# Indonesia, the-real-side = English.
set -euo pipefail
CHANNEL="$1"; PROJECT="$2"; ORIENTATION="$3"
mkdir -p out
if [ "$ORIENTATION" = vertical ]; then W=1080; H=1920; else W=1920; H=1080; fi

# Normalise every clip to the master size, preserving aspect (no stretch):
# scale to cover, centre-crop. Minimum 720HD by construction.
i=0; : > out/list.txt
for clip in inputs/clips/clip*.mp4; do
  i=$((i+1)); printf -v n "%02d" "$i"
  ffmpeg -y -i "$clip" -vf "scale=$W:$H:force_original_aspect_ratio=increase,crop=$W:$H,setsar=1,fps=30" \
    -c:v libx264 -crf 18 -preset medium -an "out/norm$n.mp4"
  echo "file 'norm$n.mp4'" >> out/list.txt
done
ffmpeg -y -f concat -safe 0 -i out/list.txt -c copy out/video-only.mp4

# Mix narration at -16 LUFS; burn subtitles when provided.
SUB=""; [ -f inputs/subs.ass ] && SUB=",subtitles=inputs/subs.ass"
ffmpeg -y -i out/video-only.mp4 -i inputs/narration.mp3 \
  -filter_complex "[1:a]loudnorm=I=-16:TP=-1.5:LRA=11[a]" \
  -map 0:v -map "[a]" -vf "null$SUB" \
  -c:v libx264 -crf 18 -preset medium -c:a aac -b:a 160k \
  -shortest -movflags +faststart out/final.mp4

# Checks: exactly one audio stream, resolution >= 720HD.
STREAMS=$(ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 out/final.mp4 | wc -l)
[ "$STREAMS" -eq 1 ] || { echo "FAIL: $STREAMS audio streams (doubled-audio gate)"; exit 1; }
read -r VW VH < <(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 out/final.mp4 | tr ',' ' ')
[ "$VW" -ge 720 ] && [ "$VH" -ge 720 ] || { echo "FAIL: ${VW}x${VH} below 720HD"; exit 1; }
echo "OK $CHANNEL $PROJECT ${VW}x${VH}, 1 audio stream"
