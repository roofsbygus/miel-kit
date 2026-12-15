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

step "last30days plugin"
# Works with or without the Claude Code terminal command. Without it (desktop app only),
# the plugin is added from the app's plugin menu instead; the setup skill walks the user through it.
LAST30_STATUS="added"
if command -v claude >/dev/null; then
  if claude plugin list 2>/dev/null | grep -q "last30days@"; then
    echo "  already installed"
  elif claude plugin marketplace add mvanhorn/last30days-skill && claude plugin install last30days@last30days-skill; then
    echo "  installed"
  else
    LAST30_STATUS="manual"
  fi
elif grep -qs "last30days@" "$HOME/.claude/plugins/installed_plugins.json"; then
  echo "  already installed"
else
  LAST30_STATUS="manual"
fi
if [ "$LAST30_STATUS" = "manual" ]; then
  echo "  LAST30DAYS_MANUAL: add it from the plugin menu (+ next to the message box > plugins), repository mvanhorn/last30days-skill, then install last30days"
fi

step "ig2agent command"
mkdir -p "$HOME/.local/bin"
chmod +x "$PLUGIN_ROOT/skills/instagram-to-agent/scripts/ig2agent"
ln -sfn "$PLUGIN_ROOT/skills/instagram-to-agent/scripts/ig2agent" "$HOME/.local/bin/ig2agent"
"$HOME/.local/bin/ig2agent" doctor || die "ig2agent is not ready"

step "~/Projects/miel and the team registry"
mkdir -p "$HOME/Projects/miel"
if [ -f "$HOME/Projects/miel/REGISTRY.md" ]; then echo "  registry already there"; else cp "$TEMPLATES/REGISTRY.md" "$HOME/Projects/miel/REGISTRY.md"; echo "  created"; fi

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
  echo "Miel is ready, except last30days: add it from the plugin menu (repository mvanhorn/last30days-skill)."
else
  echo "Miel is ready."
fi
echo "Next: close this session and start a new one in the ~/Projects/miel folder."
