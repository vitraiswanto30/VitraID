#!/usr/bin/env bash
# Generate AI clips via Google AI Studio Gemini API, model gemini-omni-1.2-flash
# (Interactions API), key from VIDEO_API_KEY secret. 720p minimum.
# Usage: generate-clips.sh <prompts-file> <out-dir> [aspect 9:16|16:9]
set -euo pipefail
PROMPTS="${1:?prompts file}"; OUT="${2:?out dir}"; ASPECT="${3:-9:16}"
MODEL="${VIDEO_MODEL:-gemini-omni-1.2-flash}"
[ -z "${VIDEO_API_KEY:-}" ] && { echo "::error::VIDEO_API_KEY secret belum dipasang"; exit 1; }
mkdir -p "$OUT"; i=0
while IFS= read -r prompt; do
  [ -z "$prompt" ] && continue; i=$((i+1)); printf -v n "%02d" "$i"
  echo "Clip $n: $prompt"
  body=$(jq -n --arg m "$MODEL" --arg p "$prompt" --arg a "$ASPECT" '{model:$m,input:$p,response_format:{type:"video",aspect_ratio:$a,resolution:"720p",duration:"8s"}}')
  resp=$(curl -s -X POST "https://generativelanguage.googleapis.com/v1beta/interactions" -H "x-goog-api-key: $VIDEO_API_KEY" -H "Content-Type: application/json" -d "$body")
  data=$(echo "$resp" | jq -r '[.steps[]?.content[]? | select(.type=="video") | .data][0] // empty')
  if [ -z "$data" ]; then echo "::error::Clip $n gagal: $(echo "$resp" | head -c 600)"; exit 1; fi
  echo "$data" | base64 -d > "$OUT/clip$n.mp4"
  echo "Clip $n tersimpan"
done < "$PROMPTS"
ls -lh "$OUT"
