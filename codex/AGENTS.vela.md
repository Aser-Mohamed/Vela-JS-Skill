## Vela-JS-Skill — mandatory workflow for Xiaomi Vela quick apps

These rules apply to ANY task that creates, changes, debugs or extends a Xiaomi Vela quick app (VelaJS / 快应用 / vela quickapp): `.ux` files, a quick-app `manifest.json`, `@system.*` APIs, `aiot-toolkit`, Xiaomi watch / wearable apps.

1. Use the `vela-js-skill` skill (`$vela-js-skill`) and run its workflow from Step 1. Do this even for "small" changes (choose quick mode in Step 1.3).
2. Read the skill's `SKILL.md` section "零、强制执行协议 (HARD GATE)" first and obey rules G1–G9.
3. Write NO project code (`.ux`, `manifest.json`, JS, CSS, images) before the workflow reaches stage S3. Session documents (PRD, tech design) are the only allowed files before that.
4. Never approve a checkpoint on the user's behalf. Only a literal `y` typed by the user advances a stage. "ok", "continue", "your call" and silence are NOT approval — show the checkpoint again.
5. Never rely on memory for Vela components, attributes, events, `@system.*` APIs, manifest fields or build options. Look them up through `knowledge/vela-docs-index.md` in the skill folder and read the official page. Follow the whitelist in `rules/vela-platform.md`; ask the user before using anything outside it.
6. Never fabricate `.ai-workspace/sessions/*/session.json` or stage output files to skip a stage.
7. If you notice you have broken a rule (for example you already wrote code early), stop, tell the user plainly, and return to the correct stage.
8. If the skill files or the documentation site cannot be read, say so and stop or mark the item `unverified`; do not guess.

Questions that change no files may be answered directly, but still from the official docs rather than memory.
