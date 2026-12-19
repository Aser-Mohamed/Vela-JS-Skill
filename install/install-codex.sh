#!/usr/bin/env bash
# Vela-JS-Skill - standalone installer for OpenAI Codex (CLI / IDE extension / app).
#
#   bash install/install-codex.sh                 # user scope  (all projects)
#   bash install/install-codex.sh --project       # this repo only (run from the project root)
#   bash install/install-codex.sh --uninstall     # remove (add --project to remove from the project)
#   bash install/install-codex.sh --dry-run       # show what would happen
#
# Copies skills/{vela-js-skill,vela-optimize,vela-ui-design} into
#   user scope:    ~/.agents/skills/   (override with VELA_CODEX_SKILLS_DIR)
#   project scope: ./.agents/skills/
# Plain skills only: nothing is written to AGENTS.md. Re-running is safe (folders are replaced).
# Upgrading from 1.x: the old managed "mandatory workflow" block in AGENTS.md is removed automatically.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAMES="vela-js-skill vela-optimize vela-ui-design"
BEGIN="<!-- BEGIN vela-js-skill (managed block - do not edit) -->"
END="<!-- END vela-js-skill -->"

SCOPE=user; ACTION=install; DRY=0
for a in "$@"; do
  case "$a" in
    --project)   SCOPE=project ;;
    --uninstall) ACTION=uninstall ;;
    --dry-run)   DRY=1 ;;
    -h|--help)   sed -n '2,12p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 64 ;;
  esac
done

if [ "$SCOPE" = project ]; then
  SKILLS_DIR="$PWD/.agents/skills"; AGENTS_FILE="$PWD/AGENTS.md"
else
  SKILLS_DIR="${VELA_CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
  AGENTS_FILE="${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
fi

run() { if [ "$DRY" = 1 ]; then echo "[dry-run] $*"; else "$@"; fi; }

# Remove the legacy 1.x managed block (if present) from AGENTS.md.
remove_legacy_block() {
  [ -f "$AGENTS_FILE" ] && grep -qF "$BEGIN" "$AGENTS_FILE" || return 0
  if [ "$DRY" = 1 ]; then echo "[dry-run] remove legacy managed block from $AGENTS_FILE"; return 0; fi
  local tmp; tmp="$(mktemp)"
  awk -v b="$BEGIN" -v e="$END" '$0==b{s=1;next} $0==e{s=0;next} !s{print}' "$AGENTS_FILE" \
    | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}' > "$tmp"
  if [ -s "$tmp" ]; then cat "$tmp" > "$AGENTS_FILE"; else rm -f "$AGENTS_FILE"; fi
  rm -f "$tmp"
}

if [ "$ACTION" = uninstall ]; then
  for n in $SKILL_NAMES; do run rm -rf "$SKILLS_DIR/$n"; done
  remove_legacy_block
  echo "Removed Vela-JS-Skill skills ($SCOPE scope). Restart Codex."
  exit 0
fi

for n in $SKILL_NAMES; do
  [ -f "$SRC/skills/$n/SKILL.md" ] || { echo "error: skills/$n/SKILL.md not found (run from a full clone of the repo)" >&2; exit 1; }
done

run mkdir -p "$SKILLS_DIR"
for n in $SKILL_NAMES; do
  run rm -rf "$SKILLS_DIR/$n"
  run cp -R "$SRC/skills/$n" "$SKILLS_DIR/$n"
done
remove_legacy_block

if [ "$DRY" = 1 ]; then echo "Dry run complete - nothing was changed."; exit 0; fi
echo "Installed Vela-JS-Skill for Codex ($SCOPE scope): $SKILL_NAMES"
echo "  folder: $SKILLS_DIR"
echo "Start a new Codex session, run /skills to confirm, then use:"
echo "  \$vela-js-skill   \$vela-optimize   \$vela-ui-design   (or just describe a Vela task)"
