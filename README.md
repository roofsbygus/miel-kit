# Miel kit 🍯

Miel turns the videos we already watch (Instagram saves, YouTube talks, our own trainings) into skills our Claude follows, with every step tied to the video and second it came from.

*Miel convierte los videos que ya vemos (guardados de Instagram, charlas de YouTube, nuestros propios entrenamientos) en habilidades que sigue nuestro Claude, con cada paso ligado al video y al segundo de donde salió.*

## Install (Mac, Claude Code)

```bash
claude plugin marketplace add roofsbygus/miel-kit
claude plugin install miel@miel-kit
```

Then open Claude Code and say: **set up Miel**. It installs everything else (about 5 to 10 minutes, no API key) and asks before it does.

## Use

From `~/Projects/miel`:

- `Go through these reels: <instagram links>`
- `Go through my saved posts from <unzipped Instagram export folder>`
- `Turn these videos into a skill: <youtube links>`
- `/last30days <topic>`

## What's inside

| Skill | What it does |
|---|---|
| instagram-to-agent | Instagram reels and saved posts to transcripts, triage, cited skills, and how-to clips |
| miel-setup | Sets up a teammate's Mac: youtube-to-agent, last30days, ig2agent, the registry and team rules |

New team skills (yt-, ig-, gus-) are added here when Gus approves them. Updates arrive automatically.

## Rules
- Saved posts and transcripts stay on each person's own Mac.
- Builds from other creators keep their method, short quotes and links, never their full transcripts or videos.
- Never put passwords or logins into files or commands.
