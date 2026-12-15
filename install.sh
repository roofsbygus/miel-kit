#!/usr/bin/env bash
# Miel install and update, for a Mac with the Claude desktop app (no terminal, no plugin menu).
# Claude runs this after the user pastes "Instala Miel ..." and says yes. Safe to run again: it updates.
#
#   git clone https://github.com/roofsbygus/miel-kit ~/.miel-kit   (or: git -C ~/.miel-kit pull)
#   bash ~/.miel-kit/install.sh
set -uo pipefail

KIT="${MIEL_KIT_HOME:-$HOME/.miel-kit}"
SKILLS="$HOME/.claude/skills"
VENDOR="$KIT/.vendor"
step() { printf '\n==> %s\n' "$*"; }
die()  { printf 'install: %s\n' "$*" >&2; exit 1; }

command -v git >/dev/null || die "git is missing. Install Apple's command line tools: xcode-select --install"
[ -d "$KIT/plugins/miel/skills" ] || die "the Miel kit is not at $KIT. Clone it first: git clone https://github.com/roofsbygus/miel-kit $KIT"

step "Miel kit (latest)"
git -C "$KIT" pull --ff-only --quiet || echo "  could not update the kit; using the copy already here"
echo "  $(git -C "$KIT" log -1 --format='%h %cd' --date=short)"

step "Miel skills into $SKILLS"
mkdir -p "$SKILLS"
for s in instagram-to-agent miel-setup; do
  rm -rf "${SKILLS:?}/$s"
  mkdir -p "$SKILLS/$s"
  cp -R "$KIT/plugins/miel/skills/$s/." "$SKILLS/$s/"
  echo "  $s"
done
if grep -qs '"miel@miel-kit"' "$HOME/.claude/plugins/installed_plugins.json"; then
  echo "  NOTE: the miel plugin is also installed from the plugin menu. Keep one: remove the plugin there, or skills will show twice."
fi

step "last30days skill"
if grep -qs "last30days@" "$HOME/.claude/plugins/installed_plugins.json"; then
  echo "  already installed as a plugin; left as it is"
else
  mkdir -p "$VENDOR"
  if [ -d "$VENDOR/last30days-skill/.git" ]; then
    git -C "$VENDOR/last30days-skill" pull --ff-only --quiet || echo "  could not update last30days; using the copy already here"
  else
    git clone --quiet --depth 1 https://github.com/mvanhorn/last30days-skill "$VENDOR/last30days-skill" || die "could not download last30days"
  fi
  rm -rf "${SKILLS:?}/last30days"
  mkdir -p "$SKILLS/last30days"
  cp -R "$VENDOR/last30days-skill/skills/last30days/." "$SKILLS/last30days/"
  echo "  last30days"
fi

step "Tools, folders and team rules (miel-setup)"
bash "$KIT/plugins/miel/skills/miel-setup/scripts/setup.sh" || die "setup stopped; see the lines above"
