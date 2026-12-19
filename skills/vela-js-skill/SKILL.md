---
name: vela-js-skill
description: >-
  Knowledge and coding skill for the Xiaomi Vela JS (VelaJS / 快应用 / quick app) framework
  on wearables: .ux pages, manifest.json, @system.* APIs, components, styles, aiot-toolkit and
  RPK builds. Use when creating, changing, debugging or explaining a Vela quick app or a Xiaomi
  watch/band app. Bundles a 143-page official docs index, platform rules, component/API cheat
  sheets and optional PRD/design playbooks. For performance see vela-optimize; for UI,
  animation and multi-screen design see vela-ui-design.
---

# vela-js-skill — VelaJS framework skill

A regular skill: load it when you work on a Vela quick app. There are **no mandatory stages, checkpoints, session files or hooks**. Do the user's task directly; use the bundled knowledge to get it right.

Paths below are relative to this skill's folder. Project output goes to the user's project, never into the skill folder.

## How to work

1. **Understand the request.** New app, new feature, bug, or question? Infer what you can from the project (`manifest.json`, `app.ux`, `src/pages`). Ask only if something blocking is unknown (e.g. target devices) and state any assumption you make.
2. **Look things up instead of guessing.** Before using a component attribute, style, event, `@system.*` method, manifest field, lifecycle hook or build option you are not certain of, find the page in `knowledge/vela-docs-index.md` and read it. The docs are at https://iot.mi.com/vela/quickapp/ (`zh` is the most current; `en` may lag). Respect API levels (`minPlatformVersion`); if a page can't be reached, say the item is unverified.
3. **Follow the platform rules** in `rules/` (see map below) — especially the component/API whitelist and forbidden dependencies in `rules/vela-platform.md`.
4. **Write the code**, small and runnable: valid `.ux` structure (one `<template>` root, `<script>`, `<style>`), flex layout, cleanup in `onDestroy`, error handling around storage/network/fetch.
5. **Check your work**: re-read changed files against the rules; build if the toolchain is available (`aiot-toolkit` / AIoT-IDE); tell the user what you could not verify (real device, simulator).

## Pick the right sibling skill (all optional, user's choice)

| Need | Skill |
|---|---|
| Faster startup, smoother lists/animation, less memory/battery, smaller .rpk | `vela-optimize` |
| Layout, element construction, animations, round / capsule / rect / large-rect screen adaptation | `vela-ui-design` |

## Knowledge map

| What | Path |
|---|---|
| Official docs index (143 pages + external resources) | `knowledge/vela-docs-index.md` |
| Development guide: structure, manifest, components, APIs, practices | `knowledge/vela-js-app.md` |
| Component / API / dev-guide / best-practice cheat sheets | `prompts/*.prompt.md` |
| Platform whitelist, forbidden deps | `rules/vela-platform.md` |
| Code quality, coding convention | `rules/vela-quality.md`, `rules/vela-coding-convention.md` |
| Layout, CSS, file format | `rules/vela-layout.md`, `rules/vela-css.md`, `rules/vela-format.md` |
| Project initialisation | `rules/project-init.md` |
| Design-driven development, Figma MCP | `rules/vela-design-driven.md`, `rules/vela-figma-mcp.md` |
| Optional PRD / tech-design / coding playbooks | `playbooks/prd.md`, `playbooks/tech-design.md`, `playbooks/coding.md` |

Load only what the task needs.

## Optional playbooks

If — and only if — the user asks for a structured process (PRD first, then technical design, then code), use `playbooks/`. They are templates and checklists, not gates; nothing is required to proceed and the user can skip any of them.

## Design files (Figma)

If the user provides a Figma link or screenshots, use `rules/vela-figma-mcp.md` and `rules/vela-design-driven.md`. Without Figma MCP, work from the description or screenshots and say so.

## Style

Reply in the user's language. Code, IDs and API names stay as in the docs.
