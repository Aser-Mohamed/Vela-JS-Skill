# Contributing

Issues and pull requests are welcome — especially fixes to device data, verified optimization rules, and docs-index links.

## Repository layout

```
.claude-plugin/        Claude Code plugin + marketplace manifests
.codex-plugin/         Codex plugin manifest
.agents/plugins/       Codex marketplace manifest
install/               Installers: install-codex.*, install-antigravity.*, sync-skills-to-antigravity.* (.sh and .ps1)
tests/                 check-docs-links.sh  (needs normal internet)
docs/                  PROMPTS.md, TROUBLESHOOTING.md, ANTIGRAVITY.md
skills/
  vela-js-skill/       SKILL.md, knowledge/, rules/, prompts/
  vela-optimize/       SKILL.md, reference/optimization-guide.md, templates/
  vela-ui-design/      SKILL.md, reference/ (screens, strategy, layout, animation)
```

## Rules for changes
- Keep each `SKILL.md` short; put detail in `reference/`, `rules/` or `knowledge/`.
- Facts about the platform must come from an official page. Mark anything unverified as a hypothesis.
- No forced steps: skills guide the agent, they don't block it.
- Keep `README.md` beginner-friendly.

## Releasing
1. Bump `version` in `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json`.
2. Commit, tag, push:
   ```bash
   git add -A
   git commit -m "Describe the change"
   git tag vX.Y.Z
   git push origin main --tags
   ```
3. Users on Claude Code update with `/plugin update vela-js-skill@vela-js-skill`.
