#!/usr/bin/env bash
# Vela-JS-Skill — standalone installer for OpenAI Codex (CLI / IDE extension / app).
#
#   bash install/install-codex.sh                 # user scope  (all projects)
#   bash install/install-codex.sh --project       # this repo only (run from the project root)
#   bash install/install-codex.sh --uninstall     # remove (add --project to remove from the project)
#   bash install/install-codex.sh --dry-run       # show what would happen
#
# What it does
#   1. copies skills/vela-js-skill  ->  <skills dir>/vela-js-skill
#        user scope:    ~/.agents/skills/        (override with VELA_CODEX_SKILLS_DIR)
#        project scope: ./.agents/skills/
#   2. adds the "mandatory workflow" rules to AGENTS.md, wrapped in markers so they can be updated/removed
#        user scope:    $CODEX_HOME/AGENTS.md    (CODEX_HOME defaults to ~/.codex)
#        project scope: ./AGENTS.md
# Re-running is safe (idempotent): the skill folder is replaced and the AGENTS.md block is rewritten in place.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SRC="$SRC/skills/vela-js-skill"
RULES_SRC="$SRC/codex/AGENTS.vela.md"
BEGIN="<!-- BEGIN vela-js-skill (managed block - do not edit) -->"
END="<!-- END vela-js-skill -->"

SCOPE=user; ACTION=install; DRY=0
for a in "$@"; do
  case "$a" in
    --project)   SCOPE=project ;;
    --uninstall) ACTION=uninstall ;;
    --dry-run)   DRY=1 ;;
    -h|--help)   sed -n '2,17p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 64 ;;
  esac
done

if [ "$SCOPE" = project ]; then
  SKILLS_DIR="$PWD/.agents/skills"; AGENTS_FILE="$PWD/AGENTS.md"
else
  SKILLS_DIR="${VELA_CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
  AGENTS_FILE="${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
fi
DEST="$SKILLS_DIR/vela-js-skill"

run() { if [ "$DRY" = 1 ]; then echo "[dry-run] $*"; else "$@"; fi; }

# Remove the managed block (if any) from a file, writing the result to stdout.
strip_block() {
  awk -v b="$BEGIN" -v e="$END" '
    $0==b {skip=1; next}
    $0==e {skip=0; next}
    !skip {print}
  ' "$1"
}

remove_block() {
  [ -f "$AGENTS_FILE" ] || return 0
  grep -qF "$BEGIN" "$AGENTS_FILE" || return 0
  local tmp; tmp="$(mktemp)"
  strip_block "$AGENTS_FILE" | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}' > "$tmp"
  if [ "$DRY" = 1 ]; then echo "[dry-run] remove managed block from $AGENTS_FILE"; rm -f "$tmp"
  elif [ -s "$tmp" ]; then cat "$tmp" > "$AGENTS_FILE"; rm -f "$tmp"
  else rm -f "$tmp" "$AGENTS_FILE"; fi
}

if [ "$ACTION" = uninstall ]; then
  run rm -rf "$DEST"
  remove_block
  echo "Removed vela-js-skill ($SCOPE scope). Restart Codex."
  exit 0
fi

[ -f "$SKILL_SRC/SKILL.md" ] || { echo "error: $SKILL_SRC/SKILL.md not found (run this script from a full clone of the repo)" >&2; exit 1; }
[ -f "$RULES_SRC" ]          || { echo "error: $RULES_SRC not found" >&2; exit 1; }

# 1) skill
run mkdir -p "$SKILLS_DIR"
run rm -rf "$DEST"
run cp -R "$SKILL_SRC" "$DEST"

# 2) AGENTS.md block (replace in place if it already exists)
run mkdir -p "$(dirname "$AGENTS_FILE")"
if [ "$DRY" = 1 ]; then
  echo "[dry-run] write managed block to $AGENTS_FILE"
else
  tmp="$(mktemp)"
  if [ -f "$AGENTS_FILE" ]; then strip_block "$AGENTS_FILE" | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}' > "$tmp"; fi
  { [ -s "$tmp" ] && printf '\n\n'; printf '%s\n' "$BEGIN"; cat "$RULES_SRC"; printf '%s\n' "$END"; } >> "$tmp"
  cat "$tmp" > "$AGENTS_FILE"; rm -f "$tmp"
fi

if [ "$DRY" = 1 ]; then echo "Dry run complete - nothing was changed."; exit 0; fi
echo "Installed vela-js-skill for Codex ($SCOPE scope)."
echo "  skill : $DEST"
echo "  rules : $AGENTS_FILE"
echo "Start a new Codex session, then run:  /skills   (it should list vela-js-skill)"
echo "Use it with:  \$vela-js-skill  or just describe a Vela quick-app task."
