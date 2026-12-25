---
name: ai-clip-generation
description: Generate AI video clips scene-by-scene for short-form explainer and serial story videos, with character consistency, frame checks, and honest handling of generation limits.
---

# AI Clip Generation

Use when a video needs generated footage per scene (Shorts, serial episodes,
restoration stages). One unique clip per scene/shot — never loop a clip to
pad duration.

## Workflow
1. Narration first. Record/finalise voice-over per segment before clip work;
   clip durations follow measured narration, never the reverse.
2. Write one prompt per scene: subject, action already moving in frame 1,
   camera, setting, style anchor. State orientation explicitly
   (vertical 9:16 portrait or 16:9 landscape) in every prompt.
3. Character consistency: pass the character sheet as reference image on
   every clip of a series; describe wardrobe/hair identically each time.
   A deliberate costume change (new season) gets its own variant sheet.
4. Wide framing: shoot from further back, subject whole and centred with
   space above/below, so later cropping never cuts head or feet.
   No text inside clips — titles, signs and labels are added in editing.
5. Batch limit: at most 6 successful generations per user message/round.
   State the allowance in any delegated brief (0 when spent).
6. Frame-check every clip (extract frames ~1s and ~mid, tile and view):
   subject whole, wardrobe consistent, no extra/missing people, action
   matches narration's first mentioned element.
7. After an overload error, check the output folder before regenerating —
   clips can arrive late; regenerating blindly creates duplicates.
8. After 3 failed attempts for one shot, stop and cover honestly from
   accepted material; disclose the cover to the owner.

## Blocks (distinguish plainly)
- Regional restriction (403): intermittent, can open/close within a day.
  Verify with exactly one real needed clip when the owner reports access
  changed; stop on refusal, no retry loop, no silent probes.
- Daily budget (429): separate limit; wait for reset, no workaround.
Uploads to video platforms are unaffected by either block.

## Honesty
Label AI visualisation as AI; never claim real footage. Correct a false
premise in the script instead of illustrating it. Native output limits
(e.g. 1280x720, not 4K) are stated plainly, never implied as upscale.

## Muse clip generation (as used in production)
- Tool: Muse video generation only — no Krea/Runway/paid credit tools.
  Remotion/ffmpeg are assembly only, never a substitute for clips.
- Reference image: pass the character sheet (or season variant sheet)
  with every clip prompt so the character stays identical across scenes.
- Prompt anatomy, in order: style anchor (e.g. black-and-white stickman
  anime, same line style as sheet) -> character + wardrobe verbatim ->
  action already moving in frame 1 -> setting -> camera move ->
  orientation stated explicitly ("vertical portrait 9:16" or
  "16:9 landscape") -> "no text, no captions, no watermark in clip".
- Native output: 720x1280 vertical / 1280x720 landscape (720HD floor);
  assembled masters 1080x1920 / 1920x1080. No native 4K — say so plainly.
- Round discipline: max 6 successful clips per round/message, then stop
  and report; next round only on the owner's "lanjut". Delegated briefs
  state the remaining allowance (0 when spent).
- After generation: frame-check (frames at ~1s and mid, tiled), reject
  clips with cropped head/feet, changed wardrobe/people, or wrong action;
  keep rejects in clips/rejected/, never silently reuse.
- Overload errors: check the output folder first — clips may arrive
  late; only regenerate what is truly missing.
- Blocks: regional restriction (403) vs daily budget (429) are separate;
  one real clip verifies reopened access, stop on refusal, no probing
  loops, no workaround tools.
- Queue order is the owner's: finish the approved queue in order
  (e.g. Shorts before long-form, episode N before N+1), uploads only on
  explicit per-video approval.
