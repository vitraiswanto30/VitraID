# Auto Editor

## Decide whether Auto Editor fits

- Use Auto Editor when the job is cutting silence, dead air and quiet
  sections out of a long recording, or speeding up silent parts while
  keeping the loud parts at normal speed.

- Do not use Auto Editor for precise beat assembly, subtitle timing or
  multi clip layouts, since those need explicit trims and measured
  speech bounds, and use `skills/ffmpeg` for that work instead.

- Install with `pip install auto-editor` (it needs ffmpeg on the PATH)
  and confirm the version with `auto-editor --version` before the first
  run in a new environment, since flags change between major versions.

## Inspect before editing

- Run the `info` command on the input first to see duration, streams
  and audio levels, and play the start and end of the file so a bad
  source is caught before editing.

- Run the `levels` command when the silence threshold is unclear, since
  a threshold picked blindly either cuts quiet speech or leaves long
  pauses in place.

- Keep the original file untouched and write every edit to a new output
  file with `-o`, so a bad edit never destroys the only copy.

## Cut silence with an explicit rule

- Edit by audio level with `--edit audio` as the default rule, set
  `--margin` to keep a short cushion around loud sections, and start
  with the default margin of `0.2s` unless the speech needs more
  breathing room.

- Remove silent sections completely with the default `cut` action for
  silent parts, or slow them with `speed` when a pause should stay
  audible but shorter, and keep sounded sections at speed 1.

- Cut exact ranges with `--cut-out` and protect exact ranges with
  `--add-in` when a section must survive regardless of its level, and
  set a speed for one range with `--set-speed-for-range` instead of
  re-editing the whole file.

- Set the timeline frame rate, sample rate and resolution explicitly
  with `--time-base`, `--sample-rate` and `--resolution` when the
  output must match other clips in an assembly, and check the exported
  duration against the input duration after every run.

## Export and verify

- Choose the export mode with `--export` when the default container or
  codec does not match the delivery target, and confirm the output
  codec and dimensions with `ffprobe` before handing it over.

- Spot check the first cut point and two more cut points in the output,
  since a threshold error shows up as clipped words at cut boundaries.

- Prefer downloading a source first and editing the local file when the
  source needs checking, instead of pointing Auto Editor at a URL
  directly.

## Alternatives for better results

- Transcribe the edited audio with `skills/faster-whisper` when
  subtitles must follow the words that survived the cut.

- Assemble the trimmed result with other clips and burn subtitles using
  `skills/ffmpeg`.
