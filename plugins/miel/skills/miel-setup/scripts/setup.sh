#!/usr/bin/env bash
# Miel setup for a teammate's Mac. Safe to run twice.
set -uo pipefail

HERE="$(dirname "$(/usr/bin/python3 -c 'import os,sys;print(os.path.realpath(sys.argv[1]))' "${BASH_SOURCE[0]}")")"
PLUGIN_ROOT="$(cd "$HERE/../../.." && pwd)"
TEMPLATES="$PLUGIN_ROOT/templates"
step() { printf '\n==> %s\n' "$*"; }
die()  { printf 'setup: %s\n' "$*" >&2; exit 1; }

command -v python3 >/dev/null || die "python3 is missing. Install Xcode command line tools: xcode-select --install"
command -v git >/dev/null || die "git is missing. Install Xcode command line tools: xcode-select --install"
[ -f "$TEMPLATES/CLAUDE.md" ] || die "kit files not found next to this script ($TEMPLATES)"

step "youtube-to-agent (yt-dlp, ffmpeg, Whisper in ~/.yt2agent)"
if [ -x "$HOME/.yt2agent/venv/bin/yt-dlp" ] && [ -x "$HOME/.local/bin/yt2agent" ]; then
  echo "  already installed"
else
  curl -fsSL https://raw.githubusercontent.com/JensHeitmann/youtube-to-agent/main/install.sh | bash || die "youtube-to-agent did not install"
fi

step "last30days"
# install.sh (the typed install) puts last30days in ~/.claude/skills. A plugin install also counts.
# Only when neither is there: install the plugin if the claude terminal command exists, else say how.
LAST30_STATUS="added"
if [ -f "$HOME/.claude/skills/last30days/SKILL.md" ] || grep -qs "last30days@" "$HOME/.claude/plugins/installed_plugins.json"; then
  echo "  already installed"
elif command -v claude >/dev/null && claude plugin marketplace add mvanhorn/last30days-skill && claude plugin install last30days@last30days-skill; then
  echo "  installed"
else
  LAST30_STATUS="manual"
  echo "  LAST30DAYS_MANUAL: not installed yet. Run the Miel installer (bash ~/.miel-kit/install.sh), which adds it."
fi

step "ig2agent command"
mkdir -p "$HOME/.local/bin"
# Copy the reel tools to one fixed folder and point the command there, so a plugin update
# (which moves the plugin to a new version folder) never leaves ig2agent pointing at nothing.
STABLE="$HOME/.local/share/miel/instagram-to-agent"
rm -rf "$STABLE"; mkdir -p "$STABLE"
cp -R "$PLUGIN_ROOT/skills/instagram-to-agent/scripts/." "$STABLE/"
chmod +x "$STABLE/ig2agent"
ln -sfn "$STABLE/ig2agent" "$HOME/.local/bin/ig2agent"
echo "  ig2agent -> $STABLE/ig2agent"
"$HOME/.local/bin/ig2agent" doctor || die "ig2agent is not ready"

step "~/Projects/miel and the team registry"
mkdir -p "$HOME/Projects/miel"
if [ -f "$HOME/Projects/miel/REGISTRY.md" ]; then echo "  registry already there"; else cp "$TEMPLATES/REGISTRY.md" "$HOME/Projects/miel/REGISTRY.md"; echo "  created"; fi
# Folder rules: language first (asks Spanish or English once, then remembers it in .miel-language).
cp "$TEMPLATES/PROJECT-CLAUDE.md" "$HOME/Projects/miel/CLAUDE.md"; echo "  folder rules (CLAUDE.md) updated"
case "${MIEL_LANG:-}" in
  es|en) printf '%s\n' "$MIEL_LANG" > "$HOME/Projects/miel/.miel-language"; echo "  language: $MIEL_LANG" ;;
  "") [ -s "$HOME/Projects/miel/.miel-language" ] && echo "  language: $(cat "$HOME/Projects/miel/.miel-language")" ;;
  *) echo "  MIEL_LANG must be es or en; language not saved" ;;
esac

step "Team rules file (~/.claude/CLAUDE.md)"
mkdir -p "$HOME/.claude"
if [ -f "$HOME/.claude/CLAUDE.md" ]; then
  cp "$TEMPLATES/CLAUDE.md" "$HOME/.claude/CLAUDE.miel-team.md"
  echo "  you already have a CLAUDE.md, so it was left alone. The team rules are in ~/.claude/CLAUDE.miel-team.md: merge them by hand or ask Claude to."
else
  cp "$TEMPLATES/CLAUDE.md" "$HOME/.claude/CLAUDE.md"; echo "  added"
fi

echo
if [ "$LAST30_STATUS" = "manual" ]; then
  echo "Miel is ready, except last30days (see above)."
else
  echo "Miel is ready."
fi
echo "Next: close this session and start a new one in the ~/Projects/miel folder."
