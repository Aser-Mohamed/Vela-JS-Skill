# Architecture

Vela-JS-Skill 2.x is a plugin containing **three independent, regular skills**. There are no hooks, no session state and no required stages; each skill is a `SKILL.md` that points to reference files loaded only when needed.

```
skills/
├── vela-js-skill/    SKILL.md → knowledge/, rules/, prompts/, playbooks/
├── vela-optimize/    SKILL.md → reference/optimization-guide.md, templates/
└── vela-ui-design/   SKILL.md → reference/{screen-profiles, multi-screen-strategy, layout-patterns, animation-guide}.md
```

## Design principles
- **Choosable, not forced.** Skills load when their description fits the request or when the user names them. Nothing blocks file writes.
- **Look it up, don't guess.** The framework skill routes API/component/manifest questions to `knowledge/vela-docs-index.md` (143 official pages) and asks the agent to flag anything it could not verify.
- **Progressive disclosure.** `SKILL.md` stays short; heavy material (docs index, rules, device data, guides) is read on demand.
- **Honest evidence.** The optimization skill labels findings MEASURED / CONFIRMED BY CODE / HYPOTHESIS and classifies techniques SUPPORTED / UNDOCUMENTED / UNSUPPORTED. Rules in the guides are marked as verified against a specific official page (read 2026-12-02) or as hypotheses.

## Skills
- **vela-js-skill** — framework knowledge and coding conventions. `playbooks/` holds the former S1/S2/S3 stage documents as optional templates.
- **vela-optimize** — modes: quick scan, full audit (stops for approval), apply, measure, topic dive.
- **vela-ui-design** — screen profiles, multi-screen strategy, layout patterns, animation rules.

## Packaging
- Claude Code: `.claude-plugin/plugin.json` + `marketplace.json`; skills are namespaced `/vela-js-skill:<skill>`.
- Codex: `.codex-plugin/plugin.json` (`"skills": "./skills/"`), `.agents/plugins/marketplace.json`, or `install/install-codex.{sh,ps1}` which copy the three skill folders into `~/.agents/skills/`.

## Changes from 1.x
Removed: the HARD GATE rules G1–G9, y/e/n checkpoints, `.ai-workspace` sessions, the prompt-guard / write-gate / code-guard hooks, the Codex `AGENTS.md` rules block, `reference/hooks/`.
