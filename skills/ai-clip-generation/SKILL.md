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
