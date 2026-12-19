---
name: vela-ui-design
description: Optional UI design skill for Xiaomi Vela JS quick apps - smart layout and element construction, working animations, and multi-screen adaptation for circular watches (e.g. Xiaomi Watch S4), capsule bands (Band 9/10), rectangular bands (Band 8/9 Pro) and large rectangular REDMI Watch screens. Use when designing, adapting or fixing UI, layout, animation or screen fit.
---

# vela-ui-design — screens, layout, animation (opt-in)

A **skill, not a workflow**: no stages, no mandatory approvals. Use it when the user asks for UI design, screen adaptation, animation, or "make it fit the S4 / Band / REDMI Watch". Ask at most one short question (which devices?) only if it cannot be inferred from the project; otherwise decide, state the assumption, and build.

## What to do

1. **Pick target screens.** Read `manifest.json` (`config.designWidth`) and any device list the user gave. If none, default to the three shape families (circle / rect / pill-shaped) and say so. Profiles and numbers: `reference/screen-profiles.md`.
2. **Choose a strategy** (official guidance, design page): one shape → one design; several → either three designs (capsule, circle, rect) or two when circle and rect can share (circle+rect one, capsule one). Strategy table: `reference/multi-screen-strategy.md`.
3. **Build with flex + percent + px(designWidth) as the base; use `dp` and `@media` only for what differs.** Patterns and element recipes: `reference/layout-patterns.md`.
4. **Animate only with supported properties.** Tables and recipes: `reference/animation-guide.md`. Never write an animation or transition you haven't checked against those tables.
5. **Verify** in the official multi-screen simulator (vela-watch-4.0 image has all presets plus custom sizes; width/height must be >100 and <800) and tell the user what you could not check (real device, round-corner clipping).
6. Verify every API/component/style against `../vela-js-skill/knowledge/vela-docs-index.md`.

## Hard facts to respect
- Round and pill screens have curved edges: keep primary controls and list text inside the safe area (the official page shows the safe zones graphically but gives **no numeric margins** — choose conservative margins and say they are your estimate).
- `<template>` has a single root; angle CSS needs units; `list` needs explicit height; `list-item` needs `type` and explicit size; `image src` is one whole variable.
- `@media` length features accept `dp` only and are unitless in the query; `device-type`, `aspect-ratio`, `width/height` need API level 3+, `shape` API level 2+ (`pill-shaped` 3+). Check the target device supports the level (see media-query notes in `reference/multi-screen-strategy.md`).
- Do not use icon fonts / forbidden libraries (existing plugin guard).

## Pairing
Performance of what you build: `vela-optimize`. New app or feature from scratch with PRD/design docs: `vela-js-skill`.
