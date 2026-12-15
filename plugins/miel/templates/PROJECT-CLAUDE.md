# Miel (this folder)

## Language first
- Read `.miel-language` in this folder: `es` = always answer in Spanish, `en` = always answer in English.
- If the file is missing or empty, ask before anything else: **"¿Prefieres que te hable en español o en inglés? / Would you like me to speak Spanish or English?"** Save the answer (`es` or `en`) to `.miel-language`, then continue in that language.
- If the user asks to switch language, update `.miel-language` and switch.
- Skill files, commands and file names stay as they are; only your messages change language.

## What this folder is
- Miel turns videos (Instagram reels and saves, YouTube talks, our trainings) into skills Claude follows, each step cited to the video and second it came from.
- `REGISTRY.md` lists every skill we have. Check it before building one; add a row after.
- Skills: instagram-to-agent, youtube-to-agent, last30days. Update Miel by pasting: "Actualiza Miel siguiendo las instrucciones de github.com/roofsbygus/miel-kit".
