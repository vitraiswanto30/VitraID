---
name: streamcopy
description: Lossless ffmpeg stream-copy operations — remux, trim, concat and upload copies without re-encoding, preserving audio bit-identically.
---

# Streamcopy (ffmpeg -c copy)

Use when media must be repackaged, trimmed or shrunk for upload without
quality loss or audio change. Stream copy is instant and bit-identical
for the copied streams.

## Core operations
- Remux container: `ffmpeg -i in.mkv -c copy out.mp4`
- Trim (keyframe-accurate only): `ffmpeg -ss <t> -i in.mp4 -t <d> -c copy out.mp4`
  For frame-accurate cuts, re-encode video but keep `-c:a copy`.
- Concat same-codec clips: file list + `ffmpeg -f concat -safe 0 -i list.txt -c copy out.mp4`
- Upload copy of an oversized master: re-encode video smaller, copy audio
  bit-identically: `ffmpeg -i master.mp4 -vf scale=720:-2 -c:v libx264 -crf 23 -c:a copy upload.mp4`
- Extract audio untouched: `ffmpeg -i in.mp4 -vn -c:a copy out.m4a`

## Verify
- Exactly the intended streams: `ffprobe -show_streams` (one audio stream
  for final videos — doubled audio is a defect).
- Audio identity after copy: compare stream md5
  (`ffmpeg -i f -map 0:a -c copy -f md5 -`) between master and copy.
- Duration and start timestamps sane; add `-movflags +faststart` for web.

## Limits
Stream copy cannot change resolution, codec, speed, volume or filters;
any of those require re-encoding that stream. Cuts land on keyframes —
expect up to a GOP of drift at cut points.

## Fast render
Stream copy is the fastest render there is: no decode/encode at all.
Default to `-c copy` for concat/remux/trim/upload copies, and copy the
unchanged stream (`-c:a copy` or `-c:v copy`) when only one stream is
filtered. Verify identity by stream md5 instead of re-rendering.
