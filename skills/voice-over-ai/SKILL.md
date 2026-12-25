---
name: voice-over-ai
description: AI text-to-speech voice-over for explainer and story videos — per-segment recording, consistent voice/speed, loudness, subtitle timing from measured speech, and a doubled-audio gate before upload.
---

# Voice Over AI (TTS)

## Recording
- One consistent voice per series, speed 100, never sped up to fit a
  scene — extend scene timings instead.
- Record per segment (one file per narration beat; dialogue separate from
  narration, distinct voice per character when the script calls for it).
- Spell numbers/times as spoken ("nol-nol tiga belas", "tiga belas")
  so TTS reads them naturally.
- Level narration to about -16 LUFS; ambient/clip audio low underneath
  (~0.12-0.15 gain).

## Subtitle timing
- Time cues from measured speech, never storyboard times: silence
  detection (ffmpeg silencedetect -35dB, d=0.15) plus word timestamps
  (Vosk for English, faster-whisper for Indonesian).
- Short phrase cues (<=3-4 words), word-for-word, no cue during pauses;
  stressed words highlighted. Subtitles must match spoken intonation.

## Doubled-audio gate (mandatory before upload)
1. Exactly one audio stream in the final file (ffprobe).
2. Transcript of the final mix shows each scripted sentence exactly once,
   at its planned position; no unexplained repeated phrase.
3. Any segment that sounds doubled, however slight, is re-recorded.
Small ASR models mishear some words — enough for doubling detection,
not word-perfect subtitles; state that limit plainly.
