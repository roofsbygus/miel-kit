# Miel kit 🍯

Miel turns the videos we already watch (Instagram saves, YouTube talks, our own trainings) into skills our Claude follows, with every step tied to the video and second it came from.

*Miel convierte los videos que ya vemos (guardados de Instagram, charlas de YouTube, nuestros propios entrenamientos) en habilidades que sigue nuestro Claude, con cada paso ligado al video y al segundo de donde salió.*

## Install (Mac, Claude desktop app, no terminal)

1. Open the Claude app and go to the **Code** tab. Start a session on your Mac.
2. Click the **+** next to the message box and open the plugins option.
3. Add a plugin from a GitHub repository: `roofsbygus/miel-kit`. Install **miel**.
4. Type: **set up Miel** (or *configura Miel*). Claude says what it will install and asks once. Answer yes. It takes about 5 to 10 minutes and needs no API key.
5. Done when Claude says **"Miel is ready."**

Needs a Mac with an Apple chip (M1 or newer) for the free transcription.

**Already use Claude Code in a terminal?** Same result:

```bash
claude plugin marketplace add roofsbygus/miel-kit
claude plugin install miel@miel-kit
```

Then say **set up Miel**.

## Use

Start a session in the `~/Projects/miel` folder, then:

- `Go through these reels: <instagram links>`
- `Find my Instagram download in Downloads and go through my saved posts`
- `Turn these videos into a skill: <youtube links>`
- `/last30days <topic>`

## What's inside

| Skill | What it does |
|---|---|
| instagram-to-agent | Instagram reels and saved posts to transcripts, triage, cited skills, and how-to clips |
| miel-setup | Sets up a teammate's Mac: youtube-to-agent, last30days, ig2agent, the registry and team rules |

New team skills (yt-, ig-, gus-) are added here when Gus approves them. To get them, update the miel plugin from the same plugins menu.

## Rules
- Saved posts and transcripts stay on each person's own Mac.
- Builds from other creators keep their method, short quotes and links, never their full transcripts or videos.
- Never put passwords or logins into files or commands.
- This kit is public: nothing private (clients, passwords, business details) goes into it.
