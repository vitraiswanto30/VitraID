# Motion Skills (iart-ai)

## What this is

- Motion Skills is an upstream pack of agent skills for motion graphics,
  animation and code-rendered video, published by iart.ai at
  `iart-ai/motion-skills` under the MIT license. This entry is the
  pointer kept in this repository; the pack itself stays upstream
  because it is 10 core skills with references and scripts, inside a
  larger catalogue of 56 skills across 19 packs.

- The 10 core skills are `explainer-video`, `repo-launch-video`,
  `chart-animation`, `animated-infographic`, `talking-head-b-roll`,
  `remotion-video`, `javascript-animation`, `lower-thirds`,
  `motion-art-direction` and `animation-principles`.

- It teaches an agent how to build motion in code; it is not an AI clip
  generator and does not replace `skills/generate-klip-muse` for
  scene clips.

## Install

- Install the core pack into the agent in use:

  ```bash
  npx skills add iart-ai/motion-skills
  ```

- Install a single themed pack instead when only one brief matters, for
  example `npx skills add iart-ai/tiktok-video-skills`, since packs are
  separate repositories and update separately.

- Review the bundled `scripts/` helpers before running them, as with
  any third-party skill; they freeze frames, tile contact sheets and
  probe rendered MP4s so the agent can check its own output.

## Use it in this pipeline

- Reach for `explainer-video`, `chart-animation` and
  `animated-infographic` when a The Real Side topic needs a data or
  diagram segment drawn in code instead of an AI clip.

- Reach for `lower-thirds` and `talking-head-b-roll` for overlays timed
  to narration, and `animation-principles` plus
  `motion-art-direction` to review timing and consistency before a
  render is accepted.

- Keep the channel rules on top of the pack: language per channel,
  doubled-audio gate before upload, and honest labelling of AI
  visualisation.
