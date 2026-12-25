# FFmpeg Video Toolkit

## Probe before you touch a file

- Run `ffprobe` first and record duration, dimensions, frame rate, codecs and whether an audio stream exists before planning any cut or assembly.

- Extract still frames at several timestamps with `ffmpeg -ss <time> -i <file> -frames:v 1 <out.jpg>` and look at them before judging a clip, since metadata alone never proves what is in frame.

- Measure loudness with the `volumedetect` filter and speech bounds with `silencedetect` before setting levels or subtitle times, and never guess either from a storyboard.

## Cut and assemble

- Trim with `-ss` and `-t` on the input for fast cuts and with `trim` plus `atrim` inside a filtergraph when video and audio must stay in sync through a filter chain.

- Join same codec files with the concat demuxer and stream copy when no filter is needed, and use the concat filter with matching frame rate, size and sample rate when filters are involved.

- Keep every source frame used at most once and never loop footage unless the user asked for a loop, and state the final duration and size after assembly.

- Re-encode with `libx264`, `crf 18`, `preset medium`, `pix_fmt yuv420p` and AAC audio at 192k for deliverables, and verify the output plays end to end before handing it over.

## Measure speech and build subtitles from the recording

- Run `silencedetect` with `noise=-35dB:d=0.15` first and refine with `noise=-30dB:d=0.10` when a pause is borderline, and treat only pauses found at the stricter threshold as real speech breaks.

- Place voice segments with `adelay` at the storyboard beats and time subtitle cues from the measured speech bounds of the actual recording, never from planned times.

- Burn subtitles with the `subtitles` filter and pass `fontsdir` pointing at the font folder when the ASS style names a font that fontconfig may not resolve on its own.

## Shape the picture for a fixed layout

- Scale first and crop second in one filter chain, such as `scale=936:1664,crop=936:709:0:477`, and choose the crop offset per clip so the subject the narration names stays inside the visible window.

- Draw caption bars and boxes with `drawbox` using exact pixel coordinates from the measured template geometry, and keep the bar empty during measured speech pauses.

- Round window corners by overlaying a prepared alpha mask image on the composite, and check the corners and the border in a rendered frame before delivery.

## Mix and level audio

- Lower native clip sound with `volume=0.15` under narration, delay each voice segment with `adelay`, combine with `amix` and cap peaks with `alimiter` so the mix never clips.

- Level finished narration to -16 LUFS with `loudnorm` when the user asked for a consistent narration level, and report the measured max and mean volume after the mix.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Cut silence and dead air with [Auto Editor](~/workspace/custom-skills/auto_editor/SKILL.md) when the job is trimming a long recording rather than precise beat assembly.

- Transcribe spoken words with timestamps using [Whisper.cpp](~/workspace/custom-skills/whisper_cpp/SKILL.md) when subtitle cues must follow real speech instead of planned times.

## Fast render (shorten render time)
- Encode once: build the final filter graph in a single ffmpeg pass
  (scale/crop + subtitles + loudnorm) instead of intermediate renders.
- x264 preset by purpose: `veryfast` for drafts/checks, `medium` only
  for the final master; CRF 18-20. Preset changes speed far more than
  visible quality at these sizes.
- Stream-copy whenever possible (see streamcopy skill): concat, remux
  and trims with `-c copy` are instant; re-encode only the stream that
  actually changes (video filter => `-c:a copy`).
- Parallelise per-clip normalisation (one process per clip, capped at
  CPU cores) instead of sequential; clips are independent.
- Scale early: downscale to target size in the first filter so every
  later filter works on fewer pixels; never upscale intermediates.
- Two-pass only for strict bitrate targets; single-pass CRF otherwise.
- Cache normalised clips keyed by input hash; re-runs reuse them.
- `-movflags +faststart` last (metadata move, no re-encode).
