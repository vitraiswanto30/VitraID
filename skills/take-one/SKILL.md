# Take One

## What this is

- Take One is an upstream Claude Code skill by `talsiach/take-one`
  (MIT) that turns one line of request into a finished short film —
  launch videos, ads, explainers and music videos — working through
  twelve studio roles from strategy and script to edit and a fresh-eyes
  review, with a local review room where frame notes become the next
  take. This entry is the pointer kept in this repository; the skill
  itself stays upstream.

- Films are rendered from code: a web page draws every frame as a
  function of time, headless Chrome captures the frames, ffmpeg makes
  the MP4 (1080p, 60 fps, with sound).

- Not to be confused with `atharvadeosthale/takeone`, which records
  demo videos of web apps.

## Install

- Install into the agent in use, then run its doctor script:

  ```bash
  npx skills add talsiach/take-one -g -a claude-code
  bash ~/.claude/skills/take-one/scripts/doctor.sh
  ```

  A plain clone into `~/.claude/skills/take-one` also works.

- It needs Claude Code, Node 18 or later, Google Chrome and ffmpeg. It
  is built and used on macOS and has been run end to end on Windows 11
  with Git Bash.

- Read its scripts before running them, as with any third-party skill.

## Costs and honest limits

- The code-only path is free and runs entirely on the local machine:
  type, shapes, motion, product screens and code-made sound. Code
  cannot make a real-looking person, a real place, a camera move
  through a scene, or a human voice.

- Real-looking pictures, moving shots and voices are optional paid
  add-ons (for example Higgsfield for image/video models, ElevenLabs
  for voice); the skill reads real prices first and asks before
  spending.

- A 30-second film in one session is roughly 0.4 to 0.7 million tokens
  and one to two hours, so it fits launch and brand pieces, not daily
  Shorts production.

## Use it in this pipeline

- Reach for Take One for a one-off launch or promo film, not for the
  daily Vitra ID or The Real Side queue, which keep their own
  pipelines and approvals.
