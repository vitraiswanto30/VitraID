# GSAP Animation

## Load GSAP the right way for the job

- Install GSAP with `npm install gsap` for a bundled project and import
  it with `import { gsap } from "gsap"`, or load the pinned CDN build
  `https://cdn.jsdelivr.net/npm/gsap@3.15.1/dist/gsap.min.js` for a
  plain HTML page, and confirm the script loaded before running any
  animation code.

- Load extra plugins such as ScrollTrigger from their own CDN files only
  when the page actually uses them, and register each plugin with
  `gsap.registerPlugin` before creating any animation that needs it.

- Keep the GSAP version pinned in both cases, since easing names and
  plugin behaviour change between major versions.

## Build timelines that can be seeked

- Create timelines with `gsap.timeline({ paused: true })` whenever the
  animation must be rendered frame by frame, such as inside HyperFrames
  or Remotion style output, so the renderer can jump to any time
  without playing through.

- Seek with `timeline.seek(time)` or set `timeline.progress(value)` for
  a 0 to 1 position, and never rely on wall clock time or `setTimeout`
  inside a renderable timeline.

- Set initial states with `gsap.set` before the timeline runs, so the
  first frame is correct even when the timeline starts paused at time
  zero.

## Animate transforms and opacity, not layout

- Animate `x`, `y`, `scale`, `rotation` and `opacity`, which run on the
  compositor, and avoid animating `width`, `height`, `top` and `left`,
  which force layout on every frame.

- Use `transformOrigin` explicitly for scale and rotation, such as
  `"50% 50%"` for centre scaling, and check the pivot in a still frame
  before rendering a full sequence.

- Chain motion with timeline positions, using labels and relative
  offsets such as `"<0.2"` for overlaps, instead of nesting callbacks
  that cannot be seeked.

## Choose eases that match the motion

- Use `power2.out` for entrances, `power2.inOut` for moves across the
  frame and `back.out(1.4)` for playful pops, and keep one ease per
  element family so similar elements move consistently.

- Stagger groups with `stagger: 0.06` on a single tween rather than hand
  spacing delays, and test the stagger at the real frame rate since a
  stagger that looks fine live can blur at 24 frames per second.

- Keep ScrollTrigger for live web pages only, since scroll driven motion
  cannot be seeked deterministically for video rendering, and drive
  rendered video with paused timelines instead.

## Check the result in frames

- Preview the animation in a browser, scrub to the first, middle and
  last frames, and look for jumps, clipped text and elements that start
  in the wrong place.

- Render a short test range before a full render when the timeline is
  long, and fix timing in the timeline rather than patching the
  rendered file.

## Alternatives for better results

- Render the whole HTML composition to video with `skills/hyperframes`
  when a paused GSAP timeline must become a deterministic MP4.

- Use CSS keyframes for simple loops and fades that need no sequencing,
  and keep GSAP for motion that must be timed, staggered or seeked.
