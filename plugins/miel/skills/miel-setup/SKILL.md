---
name: miel-setup
description: Set up Miel on this Mac for a new team member, or check that it is set up. Installs youtube-to-agent, last30days and the ig2agent command, creates ~/Projects/miel with the team registry, and adds the team rules file. Use when someone says "set up Miel", "install the Miel kit", "is Miel ready?", or right after installing the miel plugin.
---

# Miel setup

Gets a teammate's Mac ready to run the same Miel system as Gus. Takes about 5 to 10 minutes (the speech model download is the slow part). No API key is needed.

## Step 1: Tell the user what will be installed, then ask once

Say in plain words: youtube-to-agent (from github.com/JensHeitmann/youtube-to-agent, installs yt-dlp, ffmpeg and Whisper into ~/.yt2agent), the last30days plugin (from github.com/mvanhorn/last30days-skill), the `ig2agent` command, a ~/Projects/miel folder, and the team rules file at ~/.claude/CLAUDE.md (only if they don't already have one). Get a yes before running anything.

## Step 2: Run the setup script

```bash
bash "<this skill's folder>/scripts/setup.sh"
```
Find this skill's folder with: `find ~/.claude/plugins -type d -name miel-setup -path "*skills*" | head -1`.

Done when the script ends with "Miel is ready." If it stops, show the last lines and fix what it names.

## Step 3: First run

Tell the user to quit and reopen Claude Code, then try one of these from `~/Projects/miel`:
- `Go through these reels: <instagram links>`
- `Turn these videos into a skill: <youtube links>`
- `/last30days <a topic they care about>`

For their own saved posts: in Instagram go to Settings > Accounts Center > Your information and permissions > Download your information, pick Saved, format JSON. When the file arrives, unzip it and say `Go through my saved posts from <folder>`.

## Rules
- Never put anyone's password or login into a file or a command.
- The first time last30days runs it offers to read browser cookies: recommend saying no.
- A teammate's saved posts and transcripts stay on their own Mac. Only finished skills go back into the kit, and only when Gus approves.
