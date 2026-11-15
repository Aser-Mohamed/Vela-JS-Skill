#!/usr/bin/env bash
# Behavioural tests for the Vela-JS-Skill hooks.
# Usage: bash tests/test-hooks.sh          (runs with jq if installed, then again without jq)
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOOKS="$ROOT/hooks"
PASS=0; FAIL=0

mkbin_without_jq() {
  local b; b="$(mktemp -d)"
  for t in bash cat tr sed grep head ls dirname mkdir rm mktemp env printf touch sleep date; do
    p="$(command -v "$t" 2>/dev/null)"; [ -n "$p" ] && ln -sf "$p" "$b/$t"
  done
  echo "$b"
}

run_suite() {
  local label="$1" pathval="$2"
  echo "=== suite: $label ==="
  local W; W="$(mktemp -d)"
  local P="$W/proj"; mkdir -p "$P/src/pages/index"; : > "$P/src/app.ux"

  hook() { # hook <script> <json> [ENV=VAL]
    local s="$1" j="$2"; shift 2
    OUT="$(printf '%s' "$j" | env PATH="$pathval" "$@" bash "$HOOKS/$s" 2>"$W/err")"; RC=$?; ERR="$(cat "$W/err")"
  }
  expect() { # expect <name> <want-rc>
    if [ "$RC" -eq "$2" ]; then PASS=$((PASS+1)); echo "  ok   $1"; else FAIL=$((FAIL+1)); echo "  FAIL $1 (rc=$RC want $2)"; echo "$ERR" | head -3; fi
  }
  contains() { # contains <name> <needle> <haystack>
    if printf '%s' "$3" | grep -q "$2"; then PASS=$((PASS+1)); echo "  ok   $1"; else FAIL=$((FAIL+1)); echo "  FAIL $1 (missing '$2')"; fi
  }
  mk_session() { # mk_session <id> <mode> <stage> [docs]
    local d="$P/.ai-workspace/sessions/$1"; mkdir -p "$d"
    printf '{\n  "session_id": "%s",\n  "workflow_mode": "%s",\n  "current_stage": "%s"\n}\n' "$1" "$2" "$3" > "$d/session.json"
    if [ "${4:-}" = docs ]; then echo "# prd" > "$d/01-prd.md"; echo "# design" > "$d/02-tech-design.md"; fi
  }
  write_json() { printf '{"hook_event_name":"PreToolUse","tool_name":"%s","cwd":"%s","tool_input":{"file_path":"%s","content":"x"}}' "$1" "$P" "$2"; }
  bash_json()  { printf '{"hook_event_name":"PreToolUse","tool_name":"Bash","cwd":"%s","tool_input":{"command":"%s"}}' "$P" "$1"; }

  UX="$P/src/pages/index/index.ux"

  hook vela-workflow-gate.sh "$(write_json Write "$UX")";                      expect "no session: Write .ux blocked" 2
  contains "block message names the skill" "vela-js-skill" "$ERR"
  hook vela-workflow-gate.sh "$(write_json Write "$P/README.md")";             expect "non-Vela file allowed" 0
  hook vela-workflow-gate.sh "$(write_json Write "$P/src/js/util.js")";        expect "plain .js not gated" 0

  mk_session s1 full S1
  hook vela-workflow-gate.sh "$(write_json Edit "$UX")";                       expect "session at S1: Edit .ux blocked" 2
  rm -rf "$P/.ai-workspace"

  mk_session q1 quick S3
  hook vela-workflow-gate.sh "$(write_json Write "$UX")";                      expect "quick mode at S3: allowed" 0
  rm -rf "$P/.ai-workspace"

  mk_session f1 full S3
  hook vela-workflow-gate.sh "$(write_json Write "$UX")";                      expect "full mode at S3 without PRD/design: blocked" 2
  rm -rf "$P/.ai-workspace"

  mk_session f2 full S3 docs
  hook vela-workflow-gate.sh "$(write_json Write "$UX")";                      expect "full mode at S3 with PRD+design: allowed" 0
  hook vela-workflow-gate.sh "$(write_json MultiEdit "$P/src/manifest.json")"; expect "manifest.json allowed after gate" 0
  rm -rf "$P/.ai-workspace"

  # most recent session wins
  mk_session old quick S3; touch -d '2 hours ago' "$P/.ai-workspace/sessions/old/session.json"
  mk_session new full S1
  hook vela-workflow-gate.sh "$(write_json Write "$UX")";                      expect "newest session (S1) overrides older S3" 2
  rm -rf "$P/.ai-workspace"

  # bypass is env-only
  hook vela-workflow-gate.sh "$(write_json Write "$UX")" VELA_WORKFLOW_BYPASS=1; expect "user bypass env lifts gate" 0

  # manifest.json handling
  hook vela-workflow-gate.sh "$(write_json Write "$P/src/manifest.json")";     expect "quick-app manifest (sibling app.ux) blocked" 2
  mkdir -p "$W/ext/src"; printf '{"manifest_version":3,"name":"x"}' > "$W/ext/src/manifest.json"
  hook vela-workflow-gate.sh "$(printf '{"tool_name":"Write","cwd":"%s","tool_input":{"file_path":"%s","content":"{}"}}' "$W/ext" "$W/ext/src/manifest.json")"; expect "browser-extension manifest NOT gated" 0

  # Bash write detection
  hook vela-workflow-gate.sh "$(bash_json "echo hi > $UX")";                   expect "bash redirect into .ux blocked" 2
  hook vela-workflow-gate.sh "$(bash_json "sed -i s/a/b/ $UX")";               expect "bash sed -i on .ux blocked" 2
  hook vela-workflow-gate.sh "$(bash_json "grep foo $UX 2>/dev/null")";        expect "bash read of .ux allowed" 0
  hook vela-workflow-gate.sh "$(bash_json "cat $UX > /tmp/out.txt")";          expect "bash redirect FROM .ux allowed" 0
  hook vela-workflow-gate.sh "$(bash_json "npm run build")";                   expect "unrelated bash allowed" 0

  # Robustness: fail open
  hook vela-workflow-gate.sh "";                                               expect "empty stdin fails open" 0
  hook vela-workflow-gate.sh "not json at all";                                expect "garbage stdin fails open" 0
  hook vela-workflow-gate.sh '{"tool_name":"Write","cwd":"C:\\proj","tool_input":{"file_path":"C:\\proj\\src\\a.ux"}}'; expect "Windows-style path parsed and gated" 2

  # Prompt guard
  hook vela-prompt-guard.sh '{"hook_event_name":"UserPromptSubmit","cwd":"/x","prompt":"create a vela quick app for my watch"}'; expect "prompt guard exits 0" 0
  contains "prompt guard injects reminder (en)" "Vela-JS-Skill" "$OUT"
  hook vela-prompt-guard.sh '{"cwd":"/x","prompt":"帮我做一个快应用"}';          contains "prompt guard injects reminder (zh)" "Vela-JS-Skill" "$OUT"
  hook vela-prompt-guard.sh '{"cwd":"/x","prompt":"fix the weather widget in my react app"}'; if [ -z "$OUT" ]; then PASS=$((PASS+1)); echo "  ok   generic prompt: no reminder"; else FAIL=$((FAIL+1)); echo "  FAIL generic prompt got reminder"; fi
  hook vela-prompt-guard.sh '{"cwd":"/x","prompt":"create a vela quick app"}' VELA_WORKFLOW_BYPASS=1; if [ -z "$OUT" ]; then PASS=$((PASS+1)); echo "  ok   bypass silences prompt guard"; else FAIL=$((FAIL+1)); echo "  FAIL bypass"; fi

  # Code guard
  printf '<template><icon_font/></template>' > "$W/bad1.ux"
  hook vela-code-guard.sh "$(printf '{"tool_name":"Write","tool_input":{"file_path":"%s"}}' "$W/bad1.ux")"; expect "code guard: <icon_font> flagged" 2
  printf "<script>import axios from 'axios'</script>" > "$W/bad2.ux"
  hook vela-code-guard.sh "$(printf '{"tool_name":"Write","tool_input":{"file_path":"%s"}}' "$W/bad2.ux")"; expect "code guard: axios import flagged" 2
  printf "<script>import router from '@system.router'</script>" > "$W/ok.ux"
  hook vela-code-guard.sh "$(printf '{"tool_name":"Write","tool_input":{"file_path":"%s"}}' "$W/ok.ux")"; expect "code guard: clean .ux passes" 0
  hook vela-code-guard.sh "$(printf '{"tool_name":"Write","tool_input":{"file_path":"%s"}}' "$W/notes.md")"; expect "code guard: non-.ux ignored" 0

  rm -rf "$W"
}

run_suite "with jq (if installed)" "$PATH"
NOJQ="$(mkbin_without_jq)"
run_suite "without jq (sed fallback)" "$NOJQ"
rm -rf "$NOJQ"

echo; echo "passed: $PASS   failed: $FAIL"
[ "$FAIL" -eq 0 ]
