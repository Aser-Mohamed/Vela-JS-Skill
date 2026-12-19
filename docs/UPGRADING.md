# Upgrading from 1.x to 2.0

## What changed
2.0 removes the forced PRD → tech design → code workflow. `vela-js-skill` is now a regular skill, and two optional skills were added (`vela-optimize`, `vela-ui-design`).

| Removed in 2.0 | Replacement |
|---|---|
| Hard-gate rules G1–G9, y/e/n checkpoints | Nothing is forced; the agent works directly |
| `.ai-workspace/sessions/` files | Not used any more (safe to delete) |
| Claude Code hooks (prompt guard, write gate, code guard) | Removed |
| Codex `AGENTS.md` "mandatory workflow" block | Removed by the new installer |
| `stages/` | `playbooks/` (optional templates) |

## Claude Code

1. Update the plugin:
   ```
   /plugin update vela-js-skill@vela-js-skill
   ```
2. **Restart Claude Code** so the removed hooks are no longer loaded.
3. Check with `/skills`: you should see `vela-js-skill`, `vela-optimize` and `vela-ui-design`. If an old version is still shown, run `/plugin uninstall vela-js-skill@vela-js-skill`, then `/plugin install vela-js-skill@vela-js-skill`.
4. Optional cleanup: delete `.ai-workspace/` folders left in your projects.

## Codex — installed with the installer script (1.x Option A)

1.x put two things on your machine: the skill folder (`~/.agents/skills/vela-js-skill`) and a managed block in `AGENTS.md`. The 2.0 installer replaces the skill folder, adds the two new skills, **and removes the old block** (only the text between the `vela-js-skill` markers; your own `AGENTS.md` content is untouched).

1. Get the new version: `git pull` in your clone (or clone the repo again).
2. Re-run the installer from the repo folder.

   Windows (cmd or PowerShell):
   ```
   powershell -ExecutionPolicy Bypass -File install\install-codex.ps1
   ```
   macOS / Linux:
   ```
   bash install/install-codex.sh
   ```
   Installed per project? Run it from that project's root with `-Project` (PowerShell) or `--project` (bash).
   Used a custom skills folder? Set the same `VELA_CODEX_SKILLS_DIR` again before running.
3. Start a **new** Codex session and run `/skills`; you should see all three skills.

Preview first with `-DryRun` / `--dry-run`.

### If the old block is still in AGENTS.md
Open `%USERPROFILE%\.codex\AGENTS.md` (macOS/Linux: `~/.codex/AGENTS.md`; or `$CODEX_HOME/AGENTS.md`, or the project's `AGENTS.md`) and delete everything from
`<!-- BEGIN vela-js-skill (managed block - do not edit) -->` to `<!-- END vela-js-skill -->`, inclusive. Leaving it would keep telling Codex to run the old workflow, which no longer exists.

## Codex — installed through the Codex plugin marketplace (1.x Option B)
This route never wrote `AGENTS.md`, so there is nothing to remove. Update the marketplace entry and reinstall the plugin with the same commands you used to install it (`codex plugin marketplace add Aser-Mohamed/Vela-JS-Skill`, then `codex plugin add vela-js-skill@vela-js-skill`). If your Codex version has a different update command, check `codex plugin --help`. Then start a new session and run `/skills`.

If you ran both options in 1.x, also follow the installer steps above to remove the old `AGENTS.md` block.

## Verify the upgrade
- `/skills` lists three skills.
- Ask: "Create a Vela quick app that shows a step counter". The agent should start working directly, **without** asking you to confirm requirements or choose a workflow mode. If it still asks for `y/e/n` checkpoints, an old copy is still loaded: repeat the steps above and restart the app.

## Going back
Pin the old release: `git checkout v1.1.0` in your clone and re-run the 1.x installer, or reinstall the plugin from that tag.
