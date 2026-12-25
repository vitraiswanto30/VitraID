# HyperFrames HTML Video

## Decide whether HyperFrames fits

- Use HyperFrames when the video can be written as plain HTML, CSS, media and a seekable animation, and when the result must be deterministic and editable down to the frame without React or a bundler.

- Treat HyperFrames as an assembly and animation renderer, not a footage generator, and pair it with generated or filmed clips when the video needs real footage.

- Read the CLI help and the installed skill files before the first render in a new project, since HyperFrames is pre-1.0 and its commands and contract move between releases, and this workflow is documented from its public docs and has not been run in this workspace yet.

## Set up a project

- Confirm Node.js 22 or newer and FFmpeg are installed, then run `npx hyperframes skills update` once to install the core agent skills that match the CLI version.

- Scaffold with `npx hyperframes init <project>` and keep the composition as one `index.html` file with its media beside it, so the whole video stays readable as text.

- Pin the HyperFrames version used for the project and record it in the project notes, since a later CLI version may render the same files differently.

## Write a composition to the contract

- Mark each clip with `data-start`, `data-duration` and `data-track-index`, and size the root composition exactly to the output dimensions and frame rate, with NTSC rates kept as fractions such as `30000/1001`.

- Drive animation with a paused timeline, such as a paused GSAP timeline, CSS animation, Lottie or a custom frame adapter, and expose the global seek object `window.__hf` with `duration` and `seek(t)` so the renderer can jump to any frame.

- Keep all motion seekable and deterministic, with no timers, no autoplay and no random values during render, so the same input always produces the same frames.

- Reuse ready-made blocks from the HyperFrames catalog for transitions, overlays, captions, charts and maps when they fit, and read the block docs before changing a block's attributes.

## Preview, lint and render

- Run the linter and the preview before rendering, and fix every lint error about missing data attributes or unseekable animation first, since those are the errors that break determinism.

- Render with `npx hyperframes render`, then verify duration, dimensions, frame count and the first, middle and last frames against the composition, and re-render after any edit rather than patching the output file.

- Check caption switch frames and hard cuts frame by frame when timing matters, because sheets sampled a second apart miss short transitions and one frame flashes.

## Reverse an existing video only with the right to use it

- Reverse a video only when the user owns it or has the right to reuse it, and say so plainly before starting when the source is someone else's published work.

- Treat video reversal as a paid HyperFrames Pro feature, never run any billing command on the user's behalf, and when the CLI refuses, report why, give the user the upgrade link and the fix command to run themselves, then start again only after they have upgraded.

- Rebuild the original as it is and remix it only when the user asks, with every cut, entrance and transition measured from consecutive frames around the change.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Build the same kind of code-driven video in React with [Remotion](~/workspace/custom-skills/remotion/SKILL.md) when the project already uses React or needs Remotion's Studio and Lambda rendering.

- Assemble and subtitle filmed or generated clips with [FFmpeg](~/workspace/custom-skills/ffmpeg/SKILL.md) when the video is footage first and animation second.
