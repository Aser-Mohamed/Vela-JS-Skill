#!/usr/bin/env bash
# Copy (or link) the skills you already use in Claude Code / Codex into Google Antigravity.
#
#   bash install/sync-skills-to-antigravity.sh               # copy new skills, keep existing ones
#   bash install/sync-skills-to-antigravity.sh --dry-run     # preview only
#   bash install/sync-skills-to-antigravity.sh --force       # overwrite skills that already exist
#   bash install/sync-skills-to-antigravity.sh --link        # symlink instead of copy (stays in sync)
#   bash install/sync-skills-to-antigravity.sh --project     # target ./.agents/skills and also read ./.claude/skills
#   bash install/sync-skills-to-antigravity.sh --from DIR    # also read skills from DIR (repeatable)
#   bash install/sync-skills-to-antigravity.sh --dest DIR    # target folder (default ~/.gemini/config/skills)
#
# Reads: ~/.claude/skills, ~/.agents/skills (Codex), skills inside ~/.claude/plugins (best effort).
# A folder counts as a skill when it contains SKILL.md. Nothing is deleted from the sources.
set -euo pipefail

DEST="${VELA_ANTIGRAVITY_SKILLS_DIR:-$HOME/.gemini/config/skills}"
FORCE=0; DRY=0; LINK=0; PROJECT=0
SOURCES=("$HOME/.claude/skills" "$HOME/.agents/skills")
while [ $# -gt 0 ]; do
  case "$1" in
    --force) FORCE=1 ;;
    --dry-run) DRY=1 ;;
    --link) LINK=1 ;;
    --project) PROJECT=1 ;;
    --from) shift; [ $# -gt 0 ] || { echo "--from needs a folder" >&2; exit 64; }; SOURCES+=("$1") ;;
    --dest) shift; [ $# -gt 0 ] || { echo "--dest needs a folder" >&2; exit 64; }; DEST="$1" ;;
    -h|--help) sed -n '2,13p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "unknown option: $1 (try --help)" >&2; exit 64 ;;
  esac
  shift
done
if [ "$PROJECT" = 1 ]; then DEST="$PWD/.agents/skills"; SOURCES+=("$PWD/.claude/skills"); fi

candidates() {
  local s d
  for s in "${SOURCES[@]}"; do
    [ -d "$s" ] || continue
    for d in "$s"/*/; do [ -f "${d}SKILL.md" ] && printf '%s\n' "${d%/}"; done
  done
  if [ -d "$HOME/.claude/plugins" ]; then
    find "$HOME/.claude/plugins" -type f -name SKILL.md -path '*/skills/*' 2>/dev/null | sort -r | while IFS= read -r f; do
      d="$(dirname "$f")"
      [ "$(basename "$(dirname "$d")")" = skills ] && printf '%s\n' "$d"
    done
  fi
}

copied=0; skipped=0; seen=$'\n'
[ "$DRY" = 1 ] || mkdir -p "$DEST"
while IFS= read -r d; do
  [ -n "$d" ] || continue
  case "$d" in "$DEST"/*) continue ;; esac
  name="$(basename "$d")"
  case "$seen" in *$'\n'"$name"$'\n'*) continue ;; esac
  seen="$seen$name"$'\n'
  grep -q '^description:' "$d/SKILL.md" || echo "warning: $name has no 'description:' in SKILL.md (Antigravity needs one)"
  if { [ -e "$DEST/$name" ] || [ -L "$DEST/$name" ]; } && [ "$FORCE" = 0 ]; then
    echo "skip   $name (already in destination; use --force to overwrite)"; skipped=$((skipped+1)); continue
  fi
  if [ "$DRY" = 1 ]; then echo "[dry-run] $([ $LINK = 1 ] && echo link || echo copy) $name  <-  $d"; copied=$((copied+1)); continue; fi
  rm -rf "$DEST/$name"
  if [ "$LINK" = 1 ]; then ln -s "$d" "$DEST/$name"; else cp -R "$d" "$DEST/$name"; fi
  echo "synced $name  <-  $d"; copied=$((copied+1))
done < <(candidates)

echo "Done: $copied synced, $skipped skipped. Destination: $DEST"
[ "$DRY" = 1 ] && echo "(dry run - nothing was changed)"
echo "Restart Antigravity (CLI: /skills reload) and check Customizations -> Skills."
