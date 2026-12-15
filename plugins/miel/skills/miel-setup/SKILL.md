---
name: miel-setup
description: Set up Miel on this Mac for a new team member, or check that it is set up. Installs youtube-to-agent, last30days and the ig2agent command, creates ~/Projects/miel with the team registry, and adds the team rules file. Use when someone says "set up Miel", "configura Miel", "install the Miel kit", "is Miel ready?", or right after installing the miel plugin.
---

# Miel setup

Gets a teammate's Mac ready to run the same Miel system as Gus. Takes about 5 to 10 minutes (the speech model download is the slow part). No API key is needed, and the teammate never has to type a terminal command: you run everything, after one yes.

Most teammates use the Claude desktop app, not the terminal. Talk to them in plain words, in the language they chose (see "Language first"), and never ask them to open Terminal or paste a command.

## Language first

Before anything else, if `~/Projects/miel/.miel-language` exists, use that language (`es` Spanish, `en` English). If not, ask: **"¿Prefieres que te hable en español o en inglés? / Would you like me to speak Spanish or English?"** Use only that language from then on, and pass it to the installer as `MIEL_LANG=es` or `MIEL_LANG=en` so it is saved.

## Step 0: Check where you are running

Miel has to run on the teammate's own Mac: in the desktop app's **Code** tab (a local session) or in Claude Code in a terminal. If you cannot run commands on their Mac (you are in a regular chat, Cowork, or a cloud session), stop and tell them: open the Claude app, go to the Code tab, start a session on this Mac, and say "set up Miel" again.

Also check the chip: `uname -m`. `arm64` is an Apple chip and is ready. `x86_64` is an Intel Mac: the free transcription (mlx_whisper) does not run there yet, so say that plainly and ask them to tell their team lead before going on.

## Step 1: Tell the user what will be installed, then ask once

Say in plain words: the Miel kit in ~/.miel-kit, youtube-to-agent (from github.com/JensHeitmann/youtube-to-agent, installs yt-dlp, ffmpeg and Whisper into a private folder, ~/.yt2agent), last30days (from github.com/mvanhorn/last30days-skill), the `ig2agent` command, a ~/Projects/miel folder, and the team rules file at ~/.claude/CLAUDE.md (only if they don't already have one). Get a yes before running anything.

## Step 2: Run the installer

If the kit is in `~/.miel-kit` (the typed install), run the installer. It updates the kit, the skills and last30days, then runs setup:

```bash
if [ -d ~/.miel-kit/.git ]; then git -C ~/.miel-kit pull --ff-only; else git clone https://github.com/roofsbygus/miel-kit ~/.miel-kit; fi
MIEL_LANG=es bash ~/.miel-kit/install.sh   # or MIEL_LANG=en, from "Language first"
```

If Miel came from the plugin menu instead, run only the setup script:

```bash
SETUP="$(find ~/.claude/plugins -type f -path '*miel-setup/scripts/setup.sh' 2>/dev/null | head -1)"
bash "$SETUP"
```

- If it stops because python3 or git is missing, the Mac needs Apple's command line tools. Run `xcode-select --install`: a window opens on their Mac. Tell them to click **Install** and wait until it finishes, then run the script again.
- If it stops anywhere else, show the last lines in plain words and fix what it names.

Done when the script ends with "Miel is ready."

## Step 3: last30days, if the script could not add it

If the output has a `LAST30DAYS_MANUAL` line, run the typed installer from Step 2 (`bash ~/.miel-kit/install.sh`, cloning the kit first if needed): it adds last30days as a skill. Don't send them to the plugin menu.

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
