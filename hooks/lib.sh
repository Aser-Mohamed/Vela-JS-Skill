#!/usr/bin/env bash
# Shared helpers for the Vela-JS-Skill hooks.
# Claude Code passes hook input as JSON on STDIN (not as arguments).
# Every helper here fails open: if something cannot be parsed, hooks allow the action.

HOOK_INPUT="$(cat 2>/dev/null || true)"

# json_get <jq-expression> <plain-key>
#   Uses jq when available, otherwise a portable sed fallback (last occurrence of "<key>").
json_get() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$HOOK_INPUT" | jq -r "$1 // empty" 2>/dev/null
  else
    printf '%s' "$HOOK_INPUT" | tr '\n\r' '  ' \
      | sed -nE "s/.*\"$2\"[[:space:]]*:[[:space:]]*\"(([^\"\\\\]|\\\\.)*)\".*/\1/p" | head -n1
  fi
}

# norm_path: backslashes -> slashes, collapse duplicate slashes (Windows-safe)
norm_path() {
  printf '%s' "$1" | tr '\\' '/' | sed -E 's#//+#/#g'
}

# is_vela_file <path>   -> 0 when the path is a Vela quick-app file we gate
is_vela_file() {
  local f="$1"
  case "$f" in
    *.ux) return 0 ;;
    */src/manifest.json|src/manifest.json)
      local d; d="$(dirname "$f")"
      # Only treat manifest.json as a quick-app manifest (not a browser-extension one)
      [ -f "$d/app.ux" ] && return 0
      [ -f "$f" ] && grep -q '"router"' "$f" 2>/dev/null && return 0
      printf '%s' "$HOOK_INPUT" | grep -q 'router' && return 0
      return 1 ;;
  esac
  return 1
}

# find_sessions_root <start-dir>  -> prints <dir>/.ai-workspace/sessions when found walking upwards
find_sessions_root() {
  local d="$1" i=0 parent
  while [ -n "$d" ] && [ "$i" -lt 12 ]; do
    if [ -d "$d/.ai-workspace/sessions" ]; then printf '%s' "$d/.ai-workspace/sessions"; return 0; fi
    parent="$(dirname "$d")"
    [ "$parent" = "$d" ] && break
    d="$parent"; i=$((i + 1))
  done
  return 1
}

# latest_session_json <sessions-root> -> path of the most recently modified session.json
latest_session_json() {
  # shellcheck disable=SC2012
  ls -t "$1"/*/session.json 2>/dev/null | head -n1
}

# gate_ok <session.json> -> 0 when the workflow has legitimately reached S3
gate_ok() {
  local sess="$1" dir content
  dir="$(dirname "$sess")"
  content="$(tr -d '\n\r' < "$sess" 2>/dev/null)"
  printf '%s' "$content" | grep -Eq '"current_stage"[[:space:]]*:[[:space:]]*"S3"' || return 1
  if printf '%s' "$content" | grep -Eq '"workflow_mode"[[:space:]]*:[[:space:]]*"quick"'; then
    return 0
  fi
  [ -s "$dir/01-prd.md" ] && [ -s "$dir/02-tech-design.md" ]
}
