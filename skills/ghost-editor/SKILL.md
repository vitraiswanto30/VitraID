# Ghost Editor

## What this is

- Ghost Editor is an upstream Claude Code / Codex skill by
  `kurbaitaev/ghost-editor` (MIT) that turns a raw talking-head phone
  recording with retakes and pauses into a finished 1080x1920 reel:
  best take of each sentence, pause trimming, word-timed captions that
  stay off the face, motion graphics and checked B-roll, in 21 named
  styles. This entry is the pointer kept in this repository; the skill
  itself stays upstream.

- It edits footage of a person talking to camera. It does not generate
  AI clips and does not replace the Bimo or The Real Side pipelines.

## Install

- Install into the agent in use:

  ```bash
  npx skills add kurbaitaev/ghost-editor
  ```

  or clone it into the skills folder and follow its `docs/INSTALL.md`:

  ```bash
  git clone https://github.com/kurbaitaev/ghost-editor ~/.claude/skills/ghost-editor
  ```

- Read its install docs and scripts before running them, as with any
  third-party skill.

## Requirements and honest limits

- The tested path is a Mac with Apple silicon and a paid Claude plan
  (or Codex). Windows is a community port not run since v0.3.0, and
  Linux and Intel Macs are untested, so do not promise it runs on the
  current Windows machine or this Linux workspace.

- Setup installs ffmpeg, Node, Python, Whisper and OpenCV (about 4 GB),
  and the B-roll check needs a free Gemini API key; checked frames go
  to Google.

- A 60-second reel takes roughly 15 to 25 minutes of machine time on an
  M3 MacBook Air, and the workflow waits for approval at the plan,
  B-roll picks and preview before rendering.

- Languages tested upstream are English and Russian; Indonesian
  captions are not a tested path.
