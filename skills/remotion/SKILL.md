# Remotion Video Projects

## Decide whether Remotion fits

- Use Remotion when the video is driven by code, such as animated titles, data graphics, slideshows, captions timed to a script or a storyboard animatic, and when the result must be reproducible from source files.

- Do not use Remotion to generate footage, and do not offer a Remotion animatic as a substitute when the user asked for generated or filmed footage, since a code animatic only previews order and timing.

- Check the current Remotion license and pricing before commercial use, since the free tier has limits that change, and say plainly when a render route would cost money.

## Set up a project

- Confirm Node.js is installed and run `npx create-video@latest` to scaffold a project, then run `npx remotion --help` in the project folder and confirm the installed version before the first render, since this setup has not been run in this workspace yet.

- Keep compositions in `src`, one file per composition, and register each one in the Remotion root so the Studio and the CLI see the same list.

- Pin the Remotion version in `package.json` and commit the lockfile, because rendering must be reproducible across runs.

## Write compositions as pure functions of the frame

- Treat every composition as a pure function of the frame number, with no random values, no clock reads and no network calls during render, so the same frame always renders identically.

- Read the current frame with `useCurrentFrame` and the frame rate with `useVideoConfig`, and derive all motion from those two values.

- Animate with `interpolate` for ranges and `spring` for natural motion, and clamp every interpolation so values never run past their intended end state.

- Keep text, layout and timing in code and assets in the `public` folder, and reference them with `staticFile` so renders work outside the development server.

## Preview, render and check

- Preview in Remotion Studio to check timing and layout, then render with `npx remotion render` to MP4 with the H.264 codec, and render stills with `npx remotion still` for thumbnail and frame checks.

- Verify the rendered duration, dimensions and frame count against the composition config, and watch the first, middle and last seconds before delivery.

- Reuse the same composition for a vertical and a horizontal cut by changing the composition dimensions and re-checking every text block, since a layout built for one aspect ratio rarely fits another unchanged.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Build a deterministic HTML and animation video without React or a bundler using [HyperFrames](~/workspace/custom-skills/hyperframes/SKILL.md) when plain HTML files and a paused timeline fit the job better.

- Drive frame by frame animation inside HTML compositions with [GSAP](~/workspace/custom-skills/gsap_skill/SKILL.md) using paused timelines that can be seeked to any time.

## Fast render (shorten render time)
- Render stills/preview at half resolution and lower fps for checks;
  full 1080x1920/1920x1080 only for the final.
- Use `--concurrency` matched to CPU cores; frames are independent.
- Pre-render static layers (backgrounds, title cards) once as images
  and composite, instead of recomputing them every frame.
- Avoid per-frame filters/blur over full frame; bake effects into assets.
- Cache: reuse rendered segments whose props did not change.
- Prefer ffmpeg assembly for simple concat/subtitle work; Remotion only
  where programmatic composition is actually needed.
