# STAGE for coding agents

Your agent edits the video, on your Mac. You say what you want changed; [STAGE](https://stage.video) makes the edit, reads the file back and tells your agent whether it came out as asked.

![You ask your agent to take out the silences and add captions. It runs one command, and a 13.1-second clip comes back at 9.6 seconds, with captions.](media/cover.png)

This repository holds the skill that teaches Claude Code, Codex, Cursor and other agents to use STAGE. The app is a separate download, free while it is in beta.

## Start

**1. Install STAGE.** It needs macOS 26 or later on a Mac with Apple Silicon.

```sh
brew install --cask claps-ai/tap/stage
```

Without Homebrew, open [STAGE.dmg](https://downloads.stage.video/STAGE.dmg), which Apple has notarized, and drag STAGE to Applications.

**2. Add the skill.** In Claude Code:

```
/plugin marketplace add claps-ai/stage-skills
/plugin install stage-video@stage-video
```

In Codex, Cursor and other agents:

```sh
npx skills add claps-ai/stage-skills
```

In Claude Desktop, download `stage-mcp.mcpb` from [Releases](https://github.com/claps-ai/stage-skills/releases/latest) and open it.

If you have already run `stage setup`, your agents have the skill and you can skip this step.

**3. Ask.** Open your agent in a folder with a video and say: *"Take out the silences of talk.mp4 and add captions."*

## What you can ask

| You say | Your agent runs | What it gave with our 13-second sample |
| --- | --- | --- |
| Take out the silences and add captions | `stage edit talk.mp4 --do silences --do captions -o out.mp4` | 13.1 s became 9.6 s: 8 long pauses out, 8 caption lines in |
| Take out the silences and the ums | `stage edit talk.mp4 --do silences --do fillers -o out.mp4` | 8.5 s: 8 long pauses and 2 filler words out |
| Make it square and keep me in the frame | `stage format talk.mp4 --to 1:1 -o out.mp4` | 720×720, following the face |
| Write "Golden hour" in the middle, from second 1 to 4 | `stage overlay talk.mp4 --text "Golden hour" --at center --from 1 --to 4 -o out.mp4` | The words, at those seconds only |
| Clean the voice and set it to −15 LUFS | `stage edit talk.mp4 --do denoise --do "normalize --lufs -15" -o out.mp4` | It found the background already quiet and left it; five phrases brought to one level |
| Is it ready for Instagram? | `stage check out.mp4 --reel instagram` | No: 720×1280, not 1080×1920. The answer carries the command that fixes it |

Taking out ums needs STAGE's own speech models, about 460 MB, which no edit downloads by itself. To get them, open `stage` once in a folder with a video and ask for captions. The rest of the table works without them.

`stage --help` lists every command, and the [docs](https://stage.video/docs/) show what each one makes. The sample comes inside STAGE; the person in it was drawn and voiced by AI models.

## What it runs, sends and downloads

- The skill is one text file. It tells your agent which `stage` commands to run, and holds no program.
- The commands run on your Mac, need no account and send nothing. What they answer (words, times and, when your agent asks, frames) goes to your agent, so to the model you already use.
- Two commands can download something, only when your agent adds `--get`: `stage font` gets a free font from Google Fonts, and `stage logo` gets a logo.
- A file is never written over unless your agent adds `--force`.
- `stage-mcp.mcpb` holds a ten-line script that starts the STAGE already on your Mac. It downloads nothing.
- STAGE's own session, `stage` with no command, is separate. The [privacy policy](https://stage.video/privacy) says what it sends.

## Not for

Windows, Linux, Macs with an Intel processor, or editing by hand on a timeline.

## Help

Write to us from [stage.video/support](https://stage.video/support), or open an issue here.

The files in this repository are under the [MIT license](LICENSE). The STAGE app has its [own terms](https://stage.video/terms).
