#!/usr/bin/env bash
# UserPromptSubmit hook — injects a "use the workflow" reminder when the prompt looks Vela-related.
# stdout of a UserPromptSubmit hook is added to Claude's context. Always exits 0 (never blocks a prompt).

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
. "$DIR/lib.sh"

[ "${VELA_WORKFLOW_BYPASS:-}" = "1" ] && exit 0

PROMPT="$(json_get '.prompt' 'prompt')"
[ -z "$PROMPT" ] && exit 0

# Vela-specific terms only (no generic words like "weather" or "todo").
if printf '%s' "$PROMPT" | grep -Eiq '(^|[^a-z])vela(js)?([^a-z]|$)|quick ?app|快应用|\.ux([^a-z]|$)|aiot|小米手表|xiaomi[ -]?watch|手表应用|穿戴应用'; then
  cat <<'MSG'
[Vela-JS-Skill — mandatory workflow]
This request involves Xiaomi Vela quick-app development. You MUST invoke the `vela-js-skill` skill and run its workflow from Step 1 (requirement -> design reference -> workflow mode) before writing or editing any Vela file (.ux, quick-app manifest.json, JS/CSS). Rules: no code before stage S3; never approve a checkpoint for the user (only an explicit "y" advances); verify every API/component against knowledge/vela-docs-index.md; never fake session files. Pure questions that change no files are exempt.
MSG
  CWD="$(norm_path "$(json_get '.cwd' 'cwd')")"
  if [ -n "$CWD" ] && ROOT="$(find_sessions_root "$CWD")" && [ -n "$ROOT" ]; then
    SESS="$(latest_session_json "$ROOT")"
    if [ -n "$SESS" ]; then
      SID="$(sed -nE 's/.*"session_id"[[:space:]]*:[[:space:]]*"([^"]*)".*/\1/p' "$SESS" | head -n1)"
      STG="$(sed -nE 's/.*"current_stage"[[:space:]]*:[[:space:]]*"([^"]*)".*/\1/p' "$SESS" | head -n1)"
      [ -n "$SID" ] && echo "An existing session was found: $SID (current stage: ${STG:-unknown}). Offer to resume it before starting a new one."
    fi
  fi
fi
exit 0
