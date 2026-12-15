---
name: miel-setup
description: Set up Miel on this Mac for a new team member, or check that it is set up. Installs youtube-to-agent, last30days and the ig2agent command, creates ~/Projects/miel with the team registry, and adds the team rules file. Use when someone says "set up Miel", "configura Miel", "install the Miel kit", "is Miel ready?", or right after installing the miel plugin.
---

# Miel setup

Gets a teammate's Mac ready to run the same Miel system as Gus. Takes about 5 to 10 minutes (the speech model download is the slow part). No API key is needed, and the teammate never has to type a terminal command: you run everything, after one yes.

Most teammates use the Claude desktop app, not the terminal. Talk to them in plain words, in the language they write in, and never ask them to open Terminal or paste a command.

## Step 0: Check where you are running

Miel has to run on the teammate's own Mac: in the desktop app's **Code** tab (a local session) or in Claude Code in a terminal. If you cannot run commands on their Mac (you are in a regular chat, Cowork, or a cloud session), stop and tell them: open the Claude app, go to the Code tab, start a session on this Mac, and say "set up Miel" again.

Also check the chip: `uname -m`. `arm64` is an Apple chip and is ready. `x86_64` is an Intel Mac: the free transcription (mlx_whisper) does not run there yet, so say that plainly and ask them to tell their team lead before going on.

## Step 1: Tell the user what will be installed, then ask once

Say in plain words: youtube-to-agent (from github.com/JensHeitmann/youtube-to-agent, installs yt-dlp, ffmpeg and Whisper into a private folder, ~/.yt2agent), the last30days plugin (from github.com/mvanhorn/last30days-skill), the `ig2agent` command, a ~/Projects/miel folder, and the team rules file at ~/.claude/CLAUDE.md (only if they don't already have one). Get a yes before running anything.

## Step 2: Run the setup script

Find this skill's folder, then run the script:

```bash
SETUP="$(find ~/.claude/plugins -type f -path '*miel-setup/scripts/setup.sh' 2>/dev/null | head -1)"
bash "$SETUP"
```

If `find` returns nothing, look for `miel-setup/scripts/setup.sh` next to this SKILL.md and run that.

- If it stops because python3 or git is missing, the Mac needs Apple's command line tools. Run `xcode-select --install`: a window opens on their Mac. Tell them to click **Install** and wait until it finishes, then run the script again.
- If it stops anywhere else, show the last lines in plain words and fix what it names.

Done when the script ends with "Miel is ready."

## Step 3: last30days, if the script could not add it

If the output has a `LAST30DAYS_MANUAL` line, the Mac has no Claude Code terminal command, so last30days is added from the app instead. Walk them through it:

1. Click the **+** next to the message box and open the plugins option.
2. Add a plugin from a GitHub repository: `mvanhorn/last30days-skill`.
3. Install **last30days** from it.

The first time last30days runs, it offers to read browser cookies: recommend saying **no**.

## Step 4: First run

Tell them to close this session and start a new one in the `~/Projects/miel` folder, then try one of these:
- `Go through these reels: <instagram links>`
- `Turn these videos into a skill: <youtube links>`
- `/last30days <a topic they care about>`

For their own saved posts: in Instagram go to Settings > Accounts Center > Your information and permissions > Download your information, pick Saved, format JSON. When the file arrives in Downloads (a .zip is fine, no need to rename or unzip it), say `Find my Instagram download in Downloads and go through my saved posts`.

## Rules
- Never put anyone's password or login into a file or a command.
- A teammate's saved posts and transcripts stay on their own Mac. Only finished skills go back into the kit, and only when Gus approves.
- The kit is public on GitHub: never put client names, passwords or private business details into anything that goes into it.
