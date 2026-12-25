# faster-whisper Transcription

## Decide whether faster-whisper fits

- Use faster-whisper to transcribe narration and finished videos locally
  when the transcript must be checked before upload, since it is a
  CTranslate2 reimplementation of Whisper that runs several times faster
  than the original on CPU and needs no API key.

- Use it for the doubled-audio gate: transcribe the final mix and
  confirm each scripted sentence appears exactly once, in the planned
  voice-over position, before any upload.

- Use its word timestamps for subtitle timing when subtitles must follow
  measured speech instead of estimated script timing.

## Install and choose a model

- Install with `pip install faster-whisper`; the first run downloads the
  chosen model from Hugging Face, so allow network access and disk space
  once per model.

- Pick the model by job: `base` is enough to detect doubled or missing
  sentences, `small` or `medium` reads Indonesian more accurately, and
  `large-v3` is the most accurate but slow on CPU.

- Run on CPU with `compute_type="int8"` unless a CUDA GPU is available,
  and pin the model name in the production notes so checks stay
  comparable across videos.

## Transcribe with the settings that matter

- Always pass the language explicitly (`language="id"` for Vitra ID,
  `language="en"` for The Real Side) instead of relying on detection,
  which can flip on short or quiet segments.

- Turn on `word_timestamps=True` when subtitle timing or sentence
  positions are needed, and `vad_filter=True` when long silences make
  the model hallucinate text over quiet parts.

  ```python
  from faster_whisper import WhisperModel

  model = WhisperModel("base", device="cpu", compute_type="int8")
  segments, info = model.transcribe(
      "final.mp4", language="id", word_timestamps=True, vad_filter=True
  )
  for segment in segments:
      print(f"[{segment.start:.2f} -> {segment.end:.2f}] {segment.text}")
  ```

- Transcribe the final assembled file, not only the narration stems,
  because the doubled-audio fault this gate catches is introduced
  during assembly and mixing.

## Read the result honestly

- Expect the `base` model to mishear some Indonesian words; that is
  acceptable for doubled-sentence detection but not for word-perfect
  subtitles, so state which model produced a transcript when reporting
  a check.

- Compare the transcript against the script sentence by sentence and
  report any sentence that appears twice, is missing, or lands at the
  wrong time, instead of reporting only that transcription ran.

- Re-transcribe after every audio fix, since a corrected segment can
  shift the timing of everything after it.
