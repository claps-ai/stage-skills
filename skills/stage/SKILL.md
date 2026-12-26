---
name: stage
description: Use when asked to edit, cut, trim, caption, title, reframe, mix, check or look at a video file on this Mac, or to draw a scene into a film. STAGE verbs (facts, look, check, cut, join, mix, reframe, still, remux, retime, overlay, silences, fillers, takes, pace, mic, multicam, denoise, normalize, music, captions, title, cta, zoom, center, format, background, split, pip, broll, place, color, transitions, sfx, animation, storyboard, frame, progress, matte, cover, clips, montage, edit, defaults, draw, catalog, component, font, logo, compare) each do one thing in one command and answer in JSON.
license: MIT
compatibility: macOS 26 or later on Apple Silicon, with the STAGE app from https://stage.video/download
---

# STAGE verbs

Every verb is here: skip `stage verbs`. Read `stage <verb> --help` only for the verb you run.

- Read: `facts`, `look`, `check`, `defaults`, `catalog`, `component`, `font`, `logo`, `compare` answer about a file and never change it.
- Edit exactly what you say: `cut` (trim, keep or drop parts), `join` (clips one after another), `mix` (mute, gain, replace or add sound), `reframe` (crop, size, aspect, rotate, flip), `still` (one frame as a picture), `remux` (another container, no encode), `retime` (speed, reverse, frame rate, freeze), `overlay` (text, a logo, an .srt burned in as written), `draw` (a scene into a film) do the edit you name, and nothing else.
- Do a job by STAGE's rule: `silences`, `fillers`, `takes`, `pace`, `mic`, `multicam`, `denoise`, `normalize`, `music`, `captions`, `title`, `cta`, `zoom`, `center`, `format`, `background`, `split`, `pip`, `broll`, `place`, `color`, `transitions`, `sfx`, `animation`, `storyboard`, `frame`, `progress`, `matte`, `cover`, `clips`, `montage`, `edit` decide where by the rule STAGE's own editor uses, and `did` says what they chose.

## How to use them

- One command is the whole job: the file, what to do, `-o out.mp4`; `stage <verb> --help` for a verb's flags and examples.
- By default add `--brief` to a verb that writes: it answers `ok`, `check.passed`, the file, `did` and the error, a line each.
- The answer reads its own file back: `ok` and `check.passed` true mean done. Do not look at it or check it again.
- No need to read the video first: places take names (`--at center`, `bottom-right`, `25%,75%`), times take `end` (`end-3`), a font is any on this Mac by its name (`--font "Futura Bold"`) or one `stage font --get` fetched, a colour a name or a hex.
- Several jobs are one `stage edit <file> --do silences --do captions -o out.mp4`, one render; `--dry-run` says what it would do.
- To read: `stage facts <file> --only file`, `stage look <file>` (frames), `stage check <file> --reel instagram` (a reel's gate).
- Nothing leaves the Mac without `--get`; nothing is written over without `--force`.
- A painted film: `stage paint --help` (one frame's recipe paints every frame, no model; words go over, never painted).
- When the person corrects a job ("too many zooms"), keep it: `stage defaults set zoom.max 2 --because "too many zooms"`; every later job honours it.
- Then tell the person, in their language, in this shape and no other: `Done` the file made; `Steps` what was done, from `did`;
  `Check` passed, and what it held; `Look` only for a sheet made or an `unverified` entry worth a look, its call; `Notes` the
  `unverified` entries that matter for this file, in plain words, and anything left out. A failure starts `Failed:`: what was not done, and the call that would do it.

## The fast way to edit a reel

- Before the first raw, keep the creator's names (`stage defaults set captions.spell-file <file>`) and
  the last reel's `edit` line as the recipe.
- Start `stage facts <raw> --out facts.json` in the background at once: the cut waits for its words.
- Cut first (`takes`, `silences`, `pace`, the size), then fix the layout (when a split starts and ends, its seam, where the title
  and captions stand) and freeze both.
- Then one subagent per layer, at once: the panel (`storyboard --from` a board with `"split": true`), the caption lines
  (`captions --lines-out`, then `--lines`), the title and call to action, the sound. Each answers with its spec (a scene, a lines
  file, a `--do` line), not a video.
- Check a layer on stills: `stage edit <cut> --do … --sheet` (or `--sheet-at 2,5,end`) draws the plan's frames, no video;
  `--stretch 10-22` renders that part alone, on the whole clock.
- Render the picture once: every layer a step of one `edit`, a second `captions --lines` step a layer of its own.
- Run a whole render as a background command and go on with the next layer meanwhile.
- Sound last, once the words are checked: an `edit` run again with only its sound steps changed copies the picture it wrote.
- Run the gate once, on the delivered file: `stage check <file> --reel instagram`.
- Send a fix back to its lane: that agent changes its spec alone.
- Keep a render budget: no whole render before every layer passes on stills, three at most; `STAGE_RUN=<lane>` names a lane's
  calls, which `stage calls --run <lane>` sums by phase.

## If `stage` does not answer

- STAGE is an app the person installs. If `stage` is not found, try `/Applications/STAGE.app/Contents/Resources/bin/stage`: an app
  installed by hand is not on the PATH.
- If that is not there either, stop. Tell the person this edit needs STAGE, give them https://stage.video/download, and go on once
  `stage --version` answers. Do not install it for them, and do not switch to another tool without saying so.
- `part_missing` about speech models: no verb downloads them. Ask the person to open `stage` once in a folder with a video and ask for
  captions. Meanwhile `silences`, `captions` and everything that does not cut on words work without them.
