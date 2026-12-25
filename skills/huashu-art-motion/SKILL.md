# Huashu Art Motion

## What this is

- Huashu Art Motion is an upstream agent skill by Huashu
  (`alchaincyf/huashu-art-motion`, MIT with asset exceptions) that turns
  art styles and explainer narration into code-drawn animated video:
  36 implemented art-style recipes, 9 explainer animation grammars
  (Kurzgesagt, Vox, whiteboard, 3Blue1Brown, kinetic type and others),
  parameterized narration clips, and QA gates that block delivery when
  a shot has no real in-shot motion. This entry is the pointer kept in
  this repository; the skill itself stays upstream.

- Install only from `alchaincyf/huashu-art-motion`; same-named skills
  under other accounts are not the author's. It is a different skill
  from `huashu-motion`, which makes product launch films.

- It draws animation in code; it does not generate AI clips and does
  not replace `skills/generate-klip-muse` for scene clips.

## Install

- Install into the agent in use, then install the render browser once:

  ```bash
  npx skills add alchaincyf/huashu-art-motion
  uv run --with playwright playwright install chromium
  ```

- Rendering needs `uv`, ffmpeg and Playwright Chromium, and produces
  MP4 (1920x1080 at 30 fps by default) shot by shot, joined with
  ffmpeg.

- Read its scripts before running them, as with any third-party skill.

## Requirements and honest limits

- The skill instructions and most reference documents are in Chinese;
  only the README has an English guide, so expect to work from the
  Chinese text or translate as needed.

- Single parameterized segments cap around 8 seconds; longer narration
  is split into multi-shot sequences of roughly 2 to 6 seconds a shot.

- The code and docs are MIT, but the author's cartoon character frames
  and demo assets are excluded from MIT reuse, and some bundled fonts
  and libraries carry their own licenses.

## Use it in this pipeline

- Reach for the explainer grammars when a The Real Side topic fits a
  drawn explainer segment better than an AI clip, and for art-style
  recipes when a video needs a painted look.

- Keep the channel rules on top of the skill: one style and palette per
  film, language per channel, doubled-audio gate before upload.
