---
name: vela-optimize
description: Optional performance skill for Xiaomi Vela JS quick apps on wearables - faster startup, smoother rendering and animation, lower memory/battery, smaller .rpk. Use when the user asks to optimize, audit, speed up, shrink or fix jank/memory in a Vela quick app..
---

# vela-optimize — Vela quick-app optimization (opt-in)

This is a **skill, not a workflow**. Nothing here is mandatory: no stages, no required checkpoints, no session files. The user chooses how deep to go. Follow their choice; if they just say "optimize my app", offer the menu below in one short message and proceed with the default (Quick scan).

## Mode menu (user picks one; combinable)

| Mode | What you do | Changes files? |
|---|---|---|
| **A. Quick scan** (default) | Read the project, report the top findings against `reference/optimization-guide.md`, ranked by impact. | No |
| **B. Full audit** | Discovery → inventory → deep audit (12 areas) → `PERF_AUDIT.md`. Then stop and wait for the user's approval of which items to apply. | Only report files |
| **C. Apply** | Apply approved items one at a time, one commit per change if the project uses git, build after each. | Yes |
| **D. Measure** | Compare before/after release builds (size, startup, memory) and write `PERF_REPORT.md`. | Report only |
| **E. Topic dive** | One topic only (lists, images, animation, memory, package size, battery, startup). | As asked |

Safety defaults the user may waive ("skip the backup", "no commits"): suggest a git tag/branch or a copy before Mode C; never change features, behavior or visuals without approval — mark such items **NEEDS APPROVAL**.

## Rules that always apply

1. **Support classification.** Every technique is labelled `SUPPORTED` (documented, cite URL + API level), `UNDOCUMENTED` (only with an isolated real-device test and approval) or `UNSUPPORTED` (do not use). Never invent API/CSS support. Check `../vela-js-skill/knowledge/vela-docs-index.md` and the official docs (https://iot.mi.com/vela/quickapp/zh/ is the most current; the English site may lag).
2. **Evidence labels** on every finding: `MEASURED`, `CONFIRMED BY CODE`, or `HYPOTHESIS`. Never claim a speedup you did not measure — write "not measured".
3. **Simulator numbers are not device numbers.** The official debug docs warn that simulator performance differs from real devices.
4. **Re-verify before relying.** `reference/optimization-guide.md` marks each rule with its doc source and whether it was read from the page directly. If a rule is not marked verified, treat it as HYPOTHESIS until you check the doc.
5. **Don't fight the user's design.** Visual changes (e.g. removing border-radius, swapping an animation) are proposals, not edits.
6. Edits to `.ux` files need no other workflow or approval beyond what the chosen mode says (Mode B stops for approval before Mode C).

## How to run each mode

**A. Quick scan** — find `manifest.json`, `app.ux`, pages; skim for the highest-yield patterns in `reference/optimization-guide.md` §Checklist (non-UI data in ViewModel, reassigned arrays, uncleared timers, `list-item` without `type`/size, big images, concatenated `image src`, unsupported animation properties, `onShow` fetches, large dependencies). Output: a short ranked list with `file:line`, why, fix, evidence label.

**B. Full audit** — create from `templates/`: `DISCOVERY.md` (no questions to the user; infer from the project: entry, pages, target devices, build tool, deps), `DOC_NOTES.md` (rules re-checked against docs), `PAGE_INVENTORY.md`, then `PERF_AUDIT.md` using the table columns in `templates/PERF_AUDIT.md`. Cover the 12 areas in the guide. **Stop** after the audit and ask which IDs to apply.

**C. Apply** — recommended order (low risk → higher risk): remove dead code/deps → in-place updates & non-UI data out of ViewModel → timers/lifecycle cleanup → `static`/`.static` → list/list-item fixes → image fixes → style/animation fixes → data/storage → packaging. Build after each change; if a build or behavior check fails, revert that change.

**D. Measure** — build release before/after, compare .rpk size; startup and memory only if the user can measure on a device (give them the exact steps); otherwise "not measured". Fill `templates/PERF_REPORT.md`.

## Pairing

For layout, animation design and multi-screen adaptation use the sibling skill `vela-ui-design`. For building a new app or feature use `vela-js-skill`.
