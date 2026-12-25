# Piper Local Text-to-Speech

## Decide whether Piper fits

- Use Piper when narration must be generated offline, for free, or inside
  GitHub Actions without an API key, since Piper is a fast local neural
  text-to-speech engine (Rhasspy Piper) that runs on CPU with ONNX voices.

- Treat Piper as the fallback voice, not the main one: its quality is
  below cloud TTS, and the Indonesian voice choice is very limited, so
  final channel narration still prefers the voice in
  `skills/voice-over-ai` when that path is available.

- Keep the language rule: Vitra ID narration is Bahasa Indonesia, The
  Real Side narration is English, and the Piper voice must match the
  channel language.

## Install and get voices

- Install with `pip install piper-tts`, then download a voice with
  `python -m piper.download_voices <voice-name>`; voices come from the
  `rhasspy/piper-voices` collection on Hugging Face and each voice is an
  `.onnx` model plus a matching `.onnx.json` config.

- Start from `en_US-lessac-medium` or `en_GB-alan-medium` for English and
  check the current voice list for Indonesian (for example
  `id_ID-news_tts-medium`) before promising an Indonesian Piper voice,
  since the catalogue changes and some languages have only one voice.

- Pin the exact voice name and quality (low/medium/high) in the project
  notes, because the same text sounds different across voices and the
  narration must stay consistent across a series.

## Generate narration per segment

- Generate one audio file per narration segment, never one file for the
  whole script, so each segment can be timed, replaced and checked on
  its own during assembly:

  ```bash
  echo "Segment text here." | piper --model en_US-lessac-medium.onnx \
    --output_file seg01.wav
  ```

- Control speaking speed with `--length-scale` (higher is slower, lower
  is faster) and pause length between sentences with
  `--sentence-silence`, and keep both values identical across every
  segment of one video.

- Spell out numbers, abbreviations and names the way they should be
  spoken before generating, since Piper reads text literally and a
  misread word is only caught by listening or transcribing afterwards.

- Use the Python API (`from piper import PiperVoice`) when generating
  many segments in a script or workflow, and the CLI for one-off lines.

## Fit Piper audio into the pipeline

- Measure every generated segment's real duration with `ffprobe` and
  build subtitle timing from the measured speech, never from the
  script's estimated timing.

- Normalize loudness during assembly (the channel target is -16 LUFS)
  instead of amplifying the raw Piper WAV, which is quiet and varies
  between voices.

- Run the same doubled-audio gate as any other narration before upload:
  one audio stream, and a transcript (see `skills/faster-whisper`)
  showing each sentence exactly once.

- Record in the production notes that the narration is Piper-generated
  and which voice was used, so a later re-render can match it.
