#!/usr/bin/env bash
# Generate AI clips via Google AI Studio (Gemini API, Veo) using VIDEO_API_KEY secret.
# Usage: generate-clips.sh <prompts-file> <out-dir> [aspect 9:16|16:9]
# Prompts file: one prompt per line. Output clip01.mp4... minimum 720p.
set -euo pipefail
PROMPTS="${1:?prompts file}"; OUT="${2:?out dir}"; ASPECT="${3:-9:16}"
MODEL="${VIDEO_MODEL:-veo-3.1-fast-generate-preview}"
BASE="https://generativelanguage.googleapis.com/v1beta"
if [ -z "${VIDEO_API_KEY:-}" ]; then echo "::error::VIDEO_API_KEY secret belum dipasang"; exit 1; fi
mkdir -p "$OUT"; i=0
while IFS= read -r prompt; do
  [ -z "$prompt" ] && continue; i=$((i+1)); printf -v n "%02d" "$i"
  echo "Clip $n: $prompt"
  body=$(jq -n --arg p "$prompt" --arg a "$ASPECT" '{instances:[{prompt:$p}],parameters:{aspectRatio:$a,resolution:"720p",durationSeconds:8}}')
  resp=$(curl -s -X POST "$BASE/models/$MODEL:predictLongRunning" -H "x-goog-api-key: $VIDEO_API_KEY" -H "Content-Type: application/json" -d "$body")
  op=$(echo "$resp" | jq -r '.name // empty')
  if [ -z "$op" ]; then echo "::error::Gagal mulai clip $n: $resp"; exit 1; fi
  for t in $(seq 1 60); do
    sleep 10
    st=$(curl -s "$BASE/$op" -H "x-goog-api-key: $VIDEO_API_KEY")
    done=$(echo "$st" | jq -r '.done // false')
    if [ "$done" = "true" ]; then
      uri=$(echo "$st" | jq -r '.response.generateVideoResponse.generatedSamples[0].video.uri // empty')
      err=$(echo "$st" | jq -r '.error.message // empty')
      [ -n "$err" ] && { echo "::error::Clip $n error: $err"; exit 1; }
      [ -z "$uri" ] && { echo "::error::Clip $n selesai tanpa uri: $st"; exit 1; }
      curl -sL "$uri" -H "x-goog-api-key: $VIDEO_API_KEY" -o "$OUT/clip$n.mp4"
      echo "Clip $n tersimpan"; break
    fi
    [ "$t" = "60" ] && { echo "::error::Clip $n timeout"; exit 1; }
  done
done < "$PROMPTS"
ls -lh "$OUT"
