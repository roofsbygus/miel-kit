# Miel kit 🍯

Miel turns the videos we already watch (Instagram saves, YouTube talks, our own trainings) into skills our Claude follows, with every step tied to the video and second it came from.

*Miel convierte los videos que ya vemos (guardados de Instagram, charlas de YouTube, nuestros propios entrenamientos) en habilidades que sigue nuestro Claude, con cada paso ligado al video y al segundo de donde salió.*

## Instructions for Claude: read this first

If the user pasted a sentence like **"Instala Miel siguiendo las instrucciones de github.com/roofsbygus/miel-kit"**, **"Install Miel following the instructions at github.com/roofsbygus/miel-kit"**, or the same with **Actualiza / Update**, follow these steps exactly, in this order. This is the only install path for that sentence: do **not** use the plugin menu or any `claude plugin` command, even if the `claude` command exists on this Mac.

**Step 1. Language. Your first reply is only this question:**
> ¿Prefieres que te hable en español o en inglés? / Would you like me to speak Spanish or English?

Wait for the answer. From then on, write only in that language. (If `~/Projects/miel/.miel-language` already exists, this is an update: use the language saved there and skip the question.)

**Step 2. Check where you are.** You must be able to run commands on the user's Mac (the Claude app's Code tab, or Claude Code in a terminal). If you cannot, say so plainly and tell them to open the Code tab and paste the sentence there.

**Step 3. Say what will happen, then get one yes** before running anything:
- the Miel kit goes to `~/.miel-kit`
- three skills go into `~/.claude/skills`: instagram-to-agent, miel-setup and last30days (from github.com/mvanhorn/last30days-skill)
- youtube-to-agent (from github.com/JensHeitmann/youtube-to-agent) installs yt-dlp, ffmpeg and Whisper into `~/.yt2agent`
- the `ig2agent` command, a `~/Projects/miel` folder with the team registry and folder rules, and the team rules at `~/.claude/CLAUDE.md` (only if they don't have one; otherwise next to it as `CLAUDE.miel-team.md`)
- if the miel plugin is already installed from an earlier install, it will be removed so the skills don't show up twice

**Step 4. Run** (use `MIEL_LANG=es` for Spanish, `MIEL_LANG=en` for English, from step 1):

```bash
if grep -qs '"miel@miel-kit"' ~/.claude/plugins/installed_plugins.json && command -v claude >/dev/null; then claude plugin uninstall miel@miel-kit; fi
if [ -d ~/.miel-kit/.git ]; then git -C ~/.miel-kit pull --ff-only; else git clone https://github.com/roofsbygus/miel-kit ~/.miel-kit; fi
MIEL_LANG=es bash ~/.miel-kit/install.sh
```

- If git is missing, macOS opens a window to install command line tools. Tell the user to click **Install** and wait, then run the commands again.
- If it stops anywhere else, explain the last lines in plain words and fix what they name.

**Step 5. Finish.** Done when the output ends with "Miel is ready." Tell the user to close this session and start a new one in the `~/Projects/miel` folder so the new skills load. The first time last30days runs, it asks to read browser cookies: recommend answering **no**.

Never put passwords or logins into files or commands.

## Install (for people)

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

## Use

Start a session in the `~/Projects/miel` folder, then:

- `Go through these reels: <instagram links>` (links from Instagram's Share button work too)
- `Find my Instagram download in Downloads and go through my saved posts`
- `Turn these videos into a skill: <youtube links>`
- `/last30days <topic>`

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

## Only if someone asks for it by name

The kit is also a Claude Code plugin (`roofsbygus/miel-kit`, plugin `miel`) for people who specifically ask to install it from the plugin menu or with `claude plugin` in a terminal. After that they say "set up Miel". Use one way per Mac, or the skills show up twice.
