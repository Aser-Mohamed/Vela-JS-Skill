#!/usr/bin/env bash
# PreToolUse hook (Write | Edit | MultiEdit | Bash) — Vela-JS-Skill write gate.
#
# Blocks writes to Vela quick-app files (*.ux, quick-app src/manifest.json) until the
# vela-js-skill workflow has legitimately reached stage S3:
#   - the most recent session (.ai-workspace/sessions/*/session.json) has current_stage "S3"
#   - and, in full mode, 01-prd.md and 02-tech-design.md exist in that session directory.
# Exit 0 = allow, exit 2 = block (stderr is shown to Claude). Any parse problem = allow.
#
# Only the human user can lift the gate (see docs/HOOKS.md). It is a guardrail, not a security boundary.

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
. "$DIR/lib.sh"

[ "${VELA_WORKFLOW_BYPASS:-}" = "1" ] && exit 0

# Fast path: nothing Vela-related in the input at all.
printf '%s' "$HOOK_INPUT" | grep -Eq '\.ux|manifest\.json' || exit 0

TOOL="$(json_get '.tool_name' 'tool_name')"
CWD="$(norm_path "$(json_get '.cwd' 'cwd')")"
TARGET=""

case "$TOOL" in
  Write|Edit|MultiEdit)
    FILE="$(norm_path "$(json_get '.tool_input.file_path' 'file_path')")"
    [ -z "$FILE" ] && exit 0
    is_vela_file "$FILE" || exit 0
    TARGET="$FILE"
    ;;
  Bash)
    # Best effort: shell writes that target a .ux file (redirects, sed -i, tee, cp, mv, install, dd).
    CMD="$(json_get '.tool_input.command' 'command')"
    [ -z "$CMD" ] && CMD="$HOOK_INPUT"
    if printf '%s' "$CMD" | grep -Eq '>>?[[:space:]]*["'"'"']?[^[:space:]"'"'"'|&;]*\.ux|(sed[[:space:]]+-[a-zA-Z]*i|tee|cp|mv|install|dd)[^|;&]*\.ux'; then
      TARGET="(shell command writing a .ux file)"
    else
      exit 0
    fi
    ;;
  *) exit 0 ;;
esac

# Locate the session store: walk up from the target file's directory, then from cwd.
ROOT=""
if [ -n "$TARGET" ] && [ "${TARGET#\(}" = "$TARGET" ]; then
  ROOT="$(find_sessions_root "$(dirname "$TARGET")")" || ROOT=""
fi
[ -z "$ROOT" ] && [ -n "$CWD" ] && { ROOT="$(find_sessions_root "$CWD")" || ROOT=""; }

if [ -n "$ROOT" ]; then
  SESS="$(latest_session_json "$ROOT")"
  if [ -n "$SESS" ] && gate_ok "$SESS"; then
    exit 0
  fi
fi

cat >&2 <<MSG
VELA-JS-SKILL WORKFLOW GATE — write blocked
Target: $TARGET

This project is a Vela quick app, and no workflow session has reached stage S3 yet, so Vela files may not be written.
Required, in this order:
  1. Invoke the vela-js-skill skill and run it from Step 1 (requirement -> design reference -> workflow mode).
  2. Full mode: complete S1 (01-prd.md) and S2 (02-tech-design.md); the USER must answer "y" at each checkpoint.
     Quick mode: the user chooses it in Step 1.3.
  3. Only then, in stage S3, write the project files.
Do NOT create or edit .ai-workspace session files by hand to get around this (rule G7). If you already
wrote Vela code outside the workflow, stop, tell the user, and go back to the correct stage (rule G8).
Only the user can lift this gate.

此操作被 Vela-JS-Skill 工作流闸门拦截：请先运行 vela-js-skill 工作流并到达 S3 阶段，不要伪造 Session。
MSG
exit 2
