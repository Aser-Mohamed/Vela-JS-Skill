# Workflow enforcement hooks

Vela-JS-Skill ships three hooks that are loaded automatically when you install the plugin in **Claude Code**. They make it hard for the model to skip the workflow. (Codex does not use these hooks; see [Codex](#codex).)

> These are guardrails, not a security boundary. They exist to stop accidental shortcuts.

## What they do

| Hook | Event | Script | Behaviour |
|---|---|---|---|
| Prompt guard | `UserPromptSubmit` | `hooks/vela-prompt-guard.sh` | If the prompt mentions Vela-specific terms (`vela`, `quickapp`, `快应用`, `.ux`, `aiot`, `小米手表`, …) it adds a reminder to the model's context to use the `vela-js-skill` workflow. If an unfinished session exists it tells the model to offer resuming it. Never blocks a prompt. |
| Write gate | `PreToolUse` on `Write`, `Edit`, `MultiEdit`, `Bash` | `hooks/vela-workflow-gate.sh` | Blocks writes to `*.ux` and quick-app `src/manifest.json` unless the newest session in `.ai-workspace/sessions/` is at stage `S3` and, in full mode, `01-prd.md` and `02-tech-design.md` exist. For `Bash`, it detects redirects (`>`, `>>`), `sed -i`, `tee`, `cp`, `mv`, `install` and `dd` aimed at `.ux` files; reading a `.ux` file is allowed. |
| Code guard | `PostToolUse` on `Write`, `Edit`, `MultiEdit` | `hooks/vela-code-guard.sh` | After a `.ux` file is written, flags `<icon_font>` and imports of forbidden libraries (`vue`, `react`, `angular`, `axios`, `lodash`, `moment`, `echarts`, `antd`, `element-ui`, `vant`) so the model fixes them right away. |

Scope: only Vela files are affected. Other projects, other file types and other `manifest.json` files (for example browser extensions) are left alone. If a hook cannot read its input, or there is no session store, it allows the action.

## What you will see when it blocks

```
VELA-JS-SKILL WORKFLOW GATE — write blocked
Target: /path/to/src/pages/index/index.ux
This project is a Vela quick app, and no workflow session has reached stage S3 yet ...
```

The model is told to start the workflow (or go back to the right stage) instead of working around the block. The skill also forbids creating or editing session files by hand (rule G7).

## Turning the gate off temporarily

Only you, the user, should do this. Set the environment variable before starting Claude Code:

```bash
VELA_WORKFLOW_BYPASS=1 claude
```

It silences the prompt guard and the write gate for that session. Unset it to re-enable. To remove the hooks permanently, uninstall the plugin (`/plugin uninstall vela-js-skill@vela-js-skill`).

## Requirements

- `bash` on your `PATH`. On Windows install [Git for Windows](https://git-scm.com/download/win) (provides Git Bash) or use WSL; if hooks seem to do nothing on Windows, this is the first thing to check.
- `jq` is optional. Without it the hooks use a `sed` fallback.

## Troubleshooting

| Symptom | Likely cause and fix |
|---|---|
| Write blocked right after finishing S3 | The newest session's `session.json` does not say `"current_stage": "S3"` yet, or (full mode) `01-prd.md` / `02-tech-design.md` is missing from that session folder. Let the workflow update it; do not edit it by hand. |
| Gate blocks a `.ux` file in a project with no workflow | Expected: that is the purpose. Use quick mode in Step 1.3, or set `VELA_WORKFLOW_BYPASS=1` if you really want to skip. |
| An old session unlocks writes | The gate uses the **newest** `session.json` by modification time. Start a new session for new work, or delete finished sessions. |
| Hooks do nothing | Check `/hooks` in Claude Code, confirm the plugin is enabled with `/plugin`, and that `bash` is on your `PATH`. |

## Testing

```bash
bash tests/test-hooks.sh        # runs every case with jq, then again without jq
```

The suite covers session states, quick versus full mode, newest-session precedence, the bypass variable, manifest detection, `Bash` write detection, Windows-style paths and fail-open behaviour.

## Codex

Codex does not run these hooks. On Codex, enforcement is the skill's hard-gate rules plus the managed block that `install/install-codex.sh` writes into `AGENTS.md`. That is instruction-level, so it relies on the model following it.

## Older reference hooks (legacy, not functional as-is)

`skills/vela-js-skill/reference/hooks/` holds three earlier scripts (`validate-write.sh`, `guard-dangerous-cmd.sh`, `prompt-vela-workflow.sh`). They are **not** loaded automatically and are kept only for reference.

They read their input from the first command-line argument (`$1`), but Claude Code delivers hook input as JSON on **stdin**. Registered unchanged, they would see an empty argument and allow everything. To reuse one, adapt it to read stdin the way `hooks/lib.sh` does. `validate-write.sh` also contains a placeholder `PROJECT_ROOT` that must be edited. The plugin hooks above supersede them.
