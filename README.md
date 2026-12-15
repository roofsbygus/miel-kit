# Miel kit 🍯

Miel turns the videos we already watch (Instagram saves, YouTube talks, our own trainings) into skills our Claude follows, with every step tied to the video and second it came from.

*Miel convierte los videos que ya vemos (guardados de Instagram, charlas de YouTube, nuestros propios entrenamientos) en habilidades que sigue nuestro Claude, con cada paso ligado al video y al segundo de donde salió.*

## Install (Mac, Claude desktop app, no terminal)

1. Open the Claude app, go to the **Code** tab and start a session on your Mac.
2. Paste this sentence and press Enter:

   > **Instala Miel siguiendo las instrucciones de github.com/roofsbygus/miel-kit**
   >
   > *(English: Install Miel following the instructions at github.com/roofsbygus/miel-kit)*

3. Claude first asks **¿Español o English?** Answer the one you want: it talks to you in that language from then on. Then it says what it will install and asks once. Answer **sí / yes**. It takes about 5 to 10 minutes and needs no API key.
4. If an Apple window asks to install command line tools, click **Install**, wait, then tell Claude to continue.
5. Done when Claude says **"Miel is ready."** Close that session and start a new one in the `~/Projects/miel` folder.

**Update later:** paste `Actualiza Miel siguiendo las instrucciones de github.com/roofsbygus/miel-kit`.

Needs a Mac with an Apple chip (M1 or newer) for the free transcription.

## Instructions for Claude (install or update)

The user pasted the sentence above and wants Miel installed or updated on this Mac.

0. **Language first.** Before anything else, ask: **"¿Prefieres que te hable en español o en inglés? / Would you like me to speak Spanish or English?"** Wait for the answer and use only that language from here on. If `~/Projects/miel/.miel-language` already exists (an update), use it instead of asking. Pass the answer to the installer as `MIEL_LANG=es` or `MIEL_LANG=en`; it saves it so every Miel session after this uses the same language.
1. You must be able to run commands on the user's Mac (the desktop app's Code tab, or Claude Code in a terminal). If you cannot, say so in plain words and tell them to open the Code tab and paste the sentence there.
2. Tell the user, in their language, what will happen, then get one yes before running anything:
   - the Miel kit is downloaded to `~/.miel-kit`
   - three skills go into `~/.claude/skills`: instagram-to-agent, miel-setup and last30days (from github.com/mvanhorn/last30days-skill)
   - youtube-to-agent (from github.com/JensHeitmann/youtube-to-agent) installs yt-dlp, ffmpeg and Whisper into `~/.yt2agent`
   - the `ig2agent` command, a `~/Projects/miel` folder with the team registry, and the team rules at `~/.claude/CLAUDE.md` (only if they don't have one; otherwise the rules go next to it as `CLAUDE.miel-team.md`)
3. Run:

   ```bash
   if [ -d ~/.miel-kit/.git ]; then git -C ~/.miel-kit pull --ff-only; else git clone https://github.com/roofsbygus/miel-kit ~/.miel-kit; fi
   MIEL_LANG=es bash ~/.miel-kit/install.sh   # or MIEL_LANG=en, from step 0
   ```

   - If git is missing, macOS opens a window to install command line tools. Tell the user to click **Install** and wait, then run the commands again.
   - If it stops anywhere else, show the last lines in plain words and fix what they name.
4. Done when the output ends with "Miel is ready." Tell the user to close this session and start a new one in `~/Projects/miel` so the new skills load. The first time last30days runs, it asks to read browser cookies: recommend answering **no**.

Never put passwords or logins into files or commands.

## Use

Start a session in the `~/Projects/miel` folder, then:

- `Go through these reels: <instagram links>`
- `Find my Instagram download in Downloads and go through my saved posts`
- `Turn these videos into a skill: <youtube links>`
- `/last30days <topic>`

## Other ways to install

- **Plugin menu (desktop app):** in the Code tab, click **+** next to the message box, open plugins, add from GitHub `roofsbygus/miel-kit`, install **miel**, then say **set up Miel**.
- **Terminal:** `claude plugin marketplace add roofsbygus/miel-kit` and `claude plugin install miel@miel-kit`, then say **set up Miel**.

Use one way per Mac, or the skills show up twice.

## What's inside

| Skill | What it does |
|---|---|
| instagram-to-agent | Instagram reels and saved posts to transcripts, triage, cited skills, and how-to clips |
| miel-setup | Sets up a teammate's Mac: youtube-to-agent, last30days, ig2agent, the registry and team rules |

New team skills (yt-, ig-, gus-) are added here when Gus approves them.

## Rules
- Saved posts and transcripts stay on each person's own Mac.
- Builds from other creators keep their method, short quotes and links, never their full transcripts or videos.
- Never put passwords or logins into files or commands.
- This kit is public: nothing private (clients, passwords, business details) goes into it.
