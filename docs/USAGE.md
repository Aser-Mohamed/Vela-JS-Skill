# Usage guide

## Prerequisites
- Claude Code (or Codex) with the plugin/skills installed — see the [README](../README.md#installation).
- A Vela quick-app project (or an empty folder for a new one).
- Best results with an Opus-class model; billing and model access are provided by Anthropic (or OpenAI for Codex).

## Using the skills
Just describe the task; the agent loads the skill that fits. You can also name it.

| Goal | Example prompt |
|---|---|
| Build | "Create a Vela quick app: step counter with a daily-goal ring." |
| Change / debug | "The list in `pages/history` stutters; fix it." |
| Explain | "How does `@system.storage` work on Vela? Check the docs." |
| Optimize | "Use vela-optimize: quick scan, top 10 issues." / "Full audit, stop before changing anything." |
| UI design | "Use vela-ui-design to adapt the home page for Watch S4, Band 10 and REDMI Watch 5." |
| Animation | "Add a pulse animation to the heart icon; only use supported properties." |

Slash forms in Claude Code: `/vela-js-skill:vela-js-skill`, `/vela-js-skill:vela-optimize`, `/vela-js-skill:vela-ui-design`. In Codex: `$vela-js-skill`, `$vela-optimize`, `$vela-ui-design`.

## vela-optimize modes
1. **Quick scan** (default): read-only ranked findings.
2. **Full audit**: DISCOVERY / DOC_NOTES / PAGE_INVENTORY / PERF_AUDIT; stops for your approval.
3. **Apply**: approved items one at a time, building after each.
4. **Measure**: before/after build comparison, PERF_REPORT; unmeasured items say "not measured".
5. **Topic dive**: lists, images, animation, memory, package size, battery, startup.
Backups/commits are suggested before applying; you can waive them.

## vela-ui-design
It reads `designWidth` and your target devices, picks one/two/three designs (circle, rect, capsule), builds with flex + `%` + `px`/`dp`, adds `@media (shape: …)` only where layouts differ, and validates animations against the supported-property tables. Verify in the official multi-screen simulator and on a real device — safe-area margins are not published numerically, so the skill's margins are estimates.

## Optional structured process
If you want a PRD and tech design first, say so: the agent will use `skills/vela-js-skill/playbooks/`. It is never required.

## Limits to know
- The docs index is compiled from the official site; 16 pages were re-verified on 2026-11-15 and the rest are unchecked (run `bash tests/check-docs-links.sh` on a normal connection).
- Device data comes from the official design and media-query pages (2026-12-02); the 336×480 bands are listed at 168 dp although 336 ÷ 2.1 = 160 — read real values from `@system.device`.
- Simulator performance is not real-device performance.
