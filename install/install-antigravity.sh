#!/usr/bin/env bash
# Vela-JS-Skill - installer for Google Antigravity (IDE / App / agy CLI).
#
#   bash install/install-antigravity.sh               # all your projects
#   bash install/install-antigravity.sh --project     # this project only (run from the project root)
#   bash install/install-antigravity.sh --uninstall   # remove (add --project for a project install)
#   bash install/install-antigravity.sh --dry-run     # show what would happen
#
# Copies skills/{vela-js-skill,vela-optimize,vela-ui-design} into
#   all projects:  ~/.gemini/config/skills/   (override with VELA_ANTIGRAVITY_SKILLS_DIR)
#   one project:   ./.agents/skills/
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAMES="vela-js-skill vela-optimize vela-ui-design"
SCOPE=user; ACTION=install; DRY=0
for a in "$@"; do
  case "$a" in
    --project)   SCOPE=project ;;
    --uninstall) ACTION=uninstall ;;
    --dry-run)   DRY=1 ;;
    -h|--help)   sed -n '2,11p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 64 ;;
  esac
done

if [ "$SCOPE" = project ]; then DEST_DIR="$PWD/.agents/skills"
else DEST_DIR="${VELA_ANTIGRAVITY_SKILLS_DIR:-$HOME/.gemini/config/skills}"; fi

run() { if [ "$DRY" = 1 ]; then echo "[dry-run] $*"; else "$@"; fi; }

if [ "$ACTION" = uninstall ]; then
  for n in $SKILL_NAMES; do run rm -rf "$DEST_DIR/$n"; done
  echo "Removed Vela-JS-Skill skills ($SCOPE scope) from $DEST_DIR."
  exit 0
fi

for n in $SKILL_NAMES; do
  [ -f "$SRC/skills/$n/SKILL.md" ] || { echo "error: skills/$n/SKILL.md not found (run from a full clone of the repo)" >&2; exit 1; }
done

run mkdir -p "$DEST_DIR"
for n in $SKILL_NAMES; do
  run rm -rf "$DEST_DIR/$n"
  run cp -R "$SRC/skills/$n" "$DEST_DIR/$n"
done

if [ "$DRY" = 1 ]; then echo "Dry run complete - nothing was changed."; exit 0; fi
echo "Installed Vela-JS-Skill for Antigravity ($SCOPE scope): $SKILL_NAMES"
echo "  folder: $DEST_DIR"
echo "Restart Antigravity (CLI: run /skills reload), then check Customizations -> Skills."
echo "Use:  /vela-js-skill   /vela-optimize   /vela-ui-design   (or just describe a Vela task)"
