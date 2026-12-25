#!/usr/bin/env bash
# Generate AI clips via CLōD API (3 free videos/day), key VIDEO_API_KEY secret.
# Usage: generate-clips.sh <prompts-file> <out-dir> [aspect]
set -euo pipefail
PROMPTS="${1:?}"; OUT="${2:?}"; ASPECT="${3:-9:16}"
MODEL="${VIDEO_MODEL:-clod/seedance-1-0-pro-fast}"
[ -z "${VIDEO_API_KEY:-}" ] && { echo "::error::VIDEO_API_KEY secret belum dipasang (key CLōD)"; exit 1; }
mkdir -p "$OUT"; i=0
while IFS= read -r prompt; do
  [ -z "$prompt" ] && continue; i=$((i+1)); printf -v n "%02d" "$i"
  body=$(jq -n --arg m "$MODEL" --arg p "$prompt" --arg a "$ASPECT" '{model:$m,prompt:$p,aspect_ratio:$a,resolution:"720p",seconds:8}')
  resp=$(curl -s -X POST https://api.clod.io/v1/videos -H "Authorization: Bearer $VIDEO_API_KEY" -H "Content-Type: application/json" -H "Idempotency-Key: vitra-$n-$(echo "$prompt"|md5sum|cut -c1-12)" -d "$body")
  id=$(echo "$resp" | jq -r '.id // empty')
  [ -z "$id" ] && { echo "::error::Clip $n gagal: $(echo "$resp"|head -c 500)"; exit 1; }
  for t in $(seq 1 90); do
    sleep 10
    st=$(curl -s "https://api.clod.io/v1/videos/$id" -H "Authorization: Bearer $VIDEO_API_KEY")
    status=$(echo "$st" | jq -r '.status // empty')
    echo "Clip $n: $status"
    [ "$status" = "completed" ] && break
    [ "$status" = "failed" ] && { echo "::error::Clip $n failed: $st"; exit 1; }
    [ "$t" = "90" ] && { echo "::error::Clip $n timeout"; exit 1; }
  done
  curl -sL "https://api.clod.io/v1/videos/$id/content" -H "Authorization: Bearer $VIDEO_API_KEY" -o "$OUT/clip$n.mp4"
  echo "Clip $n tersimpan"
done < "$PROMPTS"
ls -lh "$OUT"
