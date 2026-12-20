# Use the skills in Google Antigravity

Antigravity uses the same skill format as Claude Code and Codex: a folder with a `SKILL.md` (a `description` is required, `name` is optional). So our three skills work as they are. They only need to be in a folder Antigravity reads.

## Where Antigravity looks for skills

From the [official skills page](https://antigravity.google/docs/skills) (checked 2026-12-20):

| Where | Folder | Used by |
|---|---|---|
| One project | `<project>/.agents/skills/<skill>/` (older `.agent/skills` still works) | IDE, App, CLI |
| All projects | `~/.gemini/config/skills/<skill>/` (Windows: `%USERPROFILE%\.gemini\config\skills\`) | IDE, App, CLI |
| All projects (shared) | `~/.agents/skills/<skill>/` | App and CLI (the docs do not list it for the IDE) |

We install into `~/.gemini/config/skills`, which every Antigravity flavor reads. A community test says the official docs are out of date in places. If a skill does not appear, open **Customizations** in Antigravity to see which skills are active, and try the project folder `.agents/skills`.

## 1. Install Vela-JS-Skill for Antigravity

You need [Git](https://git-scm.com/downloads). Use a normal terminal in your user folder.

**Windows (PowerShell):**
```powershell
cd $HOME
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git
cd Vela-JS-Skill
powershell -ExecutionPolicy Bypass -File install\install-antigravity.ps1
```

**Mac / Linux:**
```bash
cd ~
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git
cd Vela-JS-Skill
bash install/install-antigravity.sh
```

For one project only, run the same script from the project's root folder with `-Project` (PowerShell) or `--project` (bash).

Restart Antigravity (in the CLI run `/skills reload`), then check **Customizations → Skills**. You should see `vela-js-skill`, `vela-optimize` and `vela-ui-design`.

## 2. Use it
Describe a Vela task, or call a skill by name: `/vela-optimize`, `/vela-ui-design`, `/vela-js-skill` (or mention it in your prompt). Prompts to copy: [PROMPTS.md](PROMPTS.md).

## 3. Bring ALL your Claude Code / Codex skills into Antigravity

One script finds your skills and copies them to Antigravity. It reads:
- Claude Code personal skills: `~/.claude/skills`
- Codex skills: `~/.agents/skills`
- Skills inside installed Claude Code plugins: `~/.claude/plugins` (best effort; if several versions are installed, the highest version folder wins)
- Any extra folder you give it

A folder counts as a skill if it contains `SKILL.md`. Nothing is deleted from the sources, and existing skills in Antigravity are skipped unless you add `-Force` / `--force`.

**Windows (PowerShell), from the Vela-JS-Skill folder:**
```powershell
# preview first
powershell -ExecutionPolicy Bypass -File install\sync-skills-to-antigravity.ps1 -DryRun
# do it
powershell -ExecutionPolicy Bypass -File install\sync-skills-to-antigravity.ps1
```

**Mac / Linux:**
```bash
bash install/sync-skills-to-antigravity.sh --dry-run
bash install/sync-skills-to-antigravity.sh
```

Options (PowerShell / bash):

| Option | What it does |
|---|---|
| `-DryRun` / `--dry-run` | Show what would happen |
| `-Force` / `--force` | Overwrite skills that already exist in Antigravity |
| `-Link` / `--link` | Link instead of copy, so updates in Claude Code / Codex show up in Antigravity automatically (Windows uses folder junctions, no admin needed) |
| `-Project` / `--project` | Install into the current project's `.agents/skills` and also read its `.claude/skills` |
| `-From "folder"` / `--from folder` | Also read skills from another folder |
| `-Dest "folder"` / `--dest folder` | Install somewhere else |

If you copied (not linked), run the script again with `-Force` after you update a skill.

### Do it by hand
Copy a skill folder into Antigravity's folder, for example in PowerShell:
```powershell
Copy-Item -Recurse "$HOME\.claude\skills\my-skill" "$HOME\.gemini\config\skills\my-skill"
```

## What will and won't carry over

| Carries over | Does not carry over |
|---|---|
| The skill's instructions and its files (references, scripts, templates) | Claude Code hooks, slash commands, subagents, MCP servers from a plugin: those are not skills |
| `name` and `description` | Claude-specific frontmatter such as `allowed-tools` (Antigravity ignores it) |
| Scripts the skill runs from its own folder | Instructions that rely on Claude-only tools (for example "use the Agent tool"): Antigravity has its own tools, so check the skill reads sensibly |

If a skill has no `description:` the script warns you, because Antigravity requires one.

## Troubleshooting
- **Skill not listed:** restart Antigravity or run `/skills reload` (CLI); open Customizations to see what is active; try the project folder `.agents/skills`.
- **Two skills with the same name:** Antigravity's rules for this are not documented, so rename one folder.
- **Antigravity does not follow a copied skill well:** it only reads the name and description each turn and opens the full `SKILL.md` when it decides the skill is relevant, so a clear `description` matters most.
