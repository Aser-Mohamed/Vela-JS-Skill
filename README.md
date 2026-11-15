# Vela-JS-Skill

**A strictly enforced, multi-stage development workflow for Xiaomi Vela quick apps (小米 Vela 快应用) — built for [Claude Code](https://claude.com/product/claude-code), and installable on [OpenAI Codex](https://developers.openai.com/codex) too.**

**Repository:** [github.com/Aser-Mohamed/Vela-JS-Skill](https://github.com/Aser-Mohamed/Vela-JS-Skill)

Vela-JS-Skill turns Claude Code into a guided workflow coordinator for VelaJS quick-app development: it takes a plain-language feature request (and, optionally, a Figma design) and walks it through requirements, technical design, and code generation — producing working `.ux` project files for Xiaomi Watch / IoT wearable targets.

---

## Table of contents

- [Why this exists](#why-this-exists)
- [How it works](#how-it-works)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Install on OpenAI Codex](#install-on-openai-codex)
- [Quick start](#quick-start)
- [Strict workflow enforcement](#strict-workflow-enforcement)
- [Workflow reference](#workflow-reference)
- [Bundled knowledge base](#bundled-knowledge-base)
- [Official docs index](#official-docs-index)
- [Project structure](#project-structure)
- [Maintainer guide: publishing and updating this repo](#maintainer-guide-publishing-and-updating-this-repo)
- [Contributing](#contributing)
- [License](#license)

---

## Why this exists

Building a Xiaomi Vela quick app means working inside a fairly narrow, well-defined platform: a specific component set, a specific `.ux` file format, Flexbox-only layout, and an API surface that doesn't tolerate guesswork borrowed from web or React Native conventions. Left to general-purpose reasoning, an LLM will happily invent APIs and layout patterns that don't exist on the platform.

Vela-JS-Skill solves this by pairing a **structured, checkpointed workflow** with a **bundled, platform-accurate knowledge base**, so Claude Code stops improvising and starts building against the actual constraints of the Vela runtime.

## How it works

Instead of a single "generate the app" prompt, the skill runs a three-stage pipeline with a human checkpoint after each stage:

```mermaid
flowchart LR
    A[Requirement + optional Figma design] --> B[S1 - PRD Generation]
    B -->|y / e / n| C[S2 - Technical Design]
    C -->|y / e / n| D[S3 - Code Generation]
    D --> E[Working Vela quick-app project]
```

At every checkpoint you respond with a single character:

| Input | Effect |
|---|---|
| `y` | Approve the current stage's output and move on |
| `e` | Give feedback and regenerate the current stage in place |
| `n` | Discard the output and start the stage over |
| `q` | Save progress and exit — resume later from the same point |
| `status` | Show progress across all three stages |
| `back` | Return to the previous stage |

A **quick mode** is also available, which skips straight to code generation for smaller, well-understood requests.

## Features

- **Three-stage guided pipeline** — PRD → Technical Design → Code Generation, each with its own checkpoint and its own output artifact.
- **Session persistence** — every run is tracked as a session under `.ai-workspace/sessions/`, so you can interrupt and resume a build at any point.
- **Bundled platform knowledge** — component/API whitelists, layout rules, `.ux` formatting rules, styling rules, naming and error-handling conventions, all loaded automatically as each stage needs them.
- **Design-driven generation** — optionally hand it a Figma link; it resolves the file and node, pulls the design data through Figma MCP, exports assets, and threads them through every stage. Falls back gracefully to description-driven generation when no Figma MCP is configured.
- **Strictly enforced workflow** — a nine-rule hard gate in the skill itself, plus (on Claude Code) plugin hooks that block writes to `.ux` files until the workflow reaches stage S3. See [Strict workflow enforcement](#strict-workflow-enforcement).
- **Official docs index** — all 143 pages of the official VelaJS docs site indexed in the knowledge base, with a mandatory "look it up, don't guess" rule for every API, component and manifest field.
- **Claude Code and Codex** — one repository, two install paths, the same skill.
- **Bilingual by design** — the workflow interface runs in Simplified Chinese (matching the primary Vela developer community), while remaining fully usable from an English-language Claude Code session.

## Requirements

| Requirement | Notes |
|---|---|
| [Claude Code](https://claude.com/product/claude-code) *(primary target)* | The skill is built and tested for Claude Code and distributed as a Claude Code plugin. It is not a standalone application. |
| [OpenAI Codex](https://developers.openai.com/codex) *(optional)* | Supported as a second target. Needs a Codex-capable OpenAI plan; billing is separate from Anthropic. See [Install on OpenAI Codex](#install-on-openai-codex). |
| An Anthropic account with access to Claude Code | Available through a [Claude Pro, Max, Team, or Enterprise plan](https://claude.com/pricing), or through the [Anthropic API](https://docs.claude.com) with billing enabled. All model access and usage is provided directly by Anthropic. |
| **Recommended model: Claude Opus 5.5** | This workflow chains requirements analysis, architectural decisions and code generation against a constrained platform API, and each stage feeds the next. An Opus-class model gives the most reliable results across all three stages; Sonnet-class models work for simpler apps but may need more `e` (edit) rounds on complex requirements. On Codex, use the strongest model your plan offers. |
| Xiaomi `aiot-toolkit` (for building/running the generated project) | Only needed once you're ready to compile and deploy the generated `.ux` project to a device or simulator — not required to use the skill itself. |
| *(Optional)* A Figma MCP connector | Needed only if you want to drive generation from a Figma design rather than a text description. |

## Installation

Vela-JS-Skill is distributed through its own Claude Code plugin marketplace, hosted directly in this repository. No separate download, build step, or manual file copying is required — everything below happens from inside Claude Code itself.

### Step 1 — Make sure the prerequisites are in place

- [Claude Code](https://claude.com/product/claude-code) is installed and you can start a session (`claude`).
- You're signed in to an Anthropic account with an active [Claude plan or API access](https://claude.com/pricing) (see [Requirements](#requirements) above).

### Step 2 — Add the marketplace

Inside a Claude Code session, run:

```
/plugin marketplace add Aser-Mohamed/Vela-JS-Skill
```

This points Claude Code at this repository's `.claude-plugin/marketplace.json`, which lists the plugin below. You only need to do this once per machine.

### Step 3 — Install the plugin

```
/plugin install vela-js-skill@vela-js-skill
```

Claude Code downloads the plugin and registers its skill immediately — **no restart required.**

### Step 4 — Verify it installed

```
/plugin
```

You should see `vela-js-skill` listed as installed and enabled. You can also run `/skills` and confirm `vela-js-skill` appears in the list.

### Step 5 — Try it

In any project directory:

```
/vela-js-skill:vela-js-skill
```

or just describe what you want in plain language (e.g. *"Create a Vela quick app that shows a step counter"*) — Claude Code will trigger the skill automatically. See [Quick start](#quick-start) below for what happens next.

### Troubleshooting

| Problem | Fix |
|---|---|
| `Marketplace "Aser-Mohamed/Vela-JS-Skill" not found` | Double-check the spelling, and that the repository is public. Re-run the `/plugin marketplace add` command. |
| Plugin installs but the skill doesn't trigger | Run `/skills` to confirm it loaded, then invoke it explicitly with `/vela-js-skill:vela-js-skill` instead of relying on auto-detection. |
| Marketplace adds fine but install fails | Run `claude plugin validate .` against a local clone of the repo to check for a manifest issue, and confirm you have network access to GitHub. |

### Updating

Whenever this repository gets a new release, update your installed copy with:

```
/plugin update vela-js-skill@vela-js-skill
```

### Uninstalling

```
/plugin uninstall vela-js-skill@vela-js-skill
```

You can also remove the marketplace entirely with `/plugin marketplace remove Aser-Mohamed/Vela-JS-Skill` if you no longer want to track it.

## Install on OpenAI Codex

The same skill runs on Codex. There are two ways to install it; **Option A is recommended** because it also installs the strict-workflow rules.

### Option A — installer script (recommended)

Clone the repository, then run the installer for your system.

**Windows (PowerShell)** — no bash needed:

```powershell
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git
cd Vela-JS-Skill
powershell -ExecutionPolicy Bypass -File install\install-codex.ps1
```

`-ExecutionPolicy Bypass` applies to this one command only and lets Windows run the script from a fresh clone. If you use PowerShell 7, replace `powershell` with `pwsh`.

**macOS / Linux (bash):**

```bash
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git
cd Vela-JS-Skill
bash install/install-codex.sh
```

Both installers do the same two things for **all your projects**:

| What | Where (Windows / macOS-Linux) |
|---|---|
| Copies the skill | `%USERPROFILE%\.agents\skills\vela-js-skill\` / `~/.agents/skills/vela-js-skill/` |
| Adds the mandatory-workflow rules (in a marked, removable block) | `%USERPROFILE%\.codex\AGENTS.md` / `~/.codex/AGENTS.md` (or `$CODEX_HOME/AGENTS.md` if set) |

Then start a new Codex session, run `/skills` to confirm `vela-js-skill` is listed, and use it with `$vela-js-skill` or just describe a Vela task.

| Variant | Windows (PowerShell) | macOS / Linux |
|---|---|---|
| One project only (run from the project root) | `... install-codex.ps1 -Project` | `bash install/install-codex.sh --project` |
| Preview without changing anything | `... install-codex.ps1 -DryRun` | `bash install/install-codex.sh --dry-run` |
| Remove it (add the project flag for a project install) | `... install-codex.ps1 -Uninstall` | `bash install/install-codex.sh --uninstall` |
| Update after a `git pull` | run the installer again (it is idempotent) | run the installer again |

(`...` stands for `powershell -ExecutionPolicy Bypass -File install\`.) Your own content in `AGENTS.md` is never touched; only the block between the `vela-js-skill` markers is managed.

> **WSL note:** running the `.sh` installer inside WSL installs into the *Linux* home directory. If Codex runs natively on Windows, use the PowerShell installer so the files land in your Windows profile.

### Option B — Codex plugin marketplace

```bash
codex plugin marketplace add Aser-Mohamed/Vela-JS-Skill
codex plugin add vela-js-skill@vela-js-skill
```

This installs the skill through Codex's plugin system. It does **not** write the `AGENTS.md` rules, so enforcement relies on the skill's own hard-gate section only. Run the Option A installer as well if you want the strict rules.

### What is enforced on Codex

Codex gets the skill's hard-gate rules (G1–G9) and the global `AGENTS.md` rules. The file-write gate hooks are a Claude Code plugin feature and are not installed on Codex, so on Codex enforcement is instruction-level. See [Strict workflow enforcement](#strict-workflow-enforcement).

## Quick start

Inside any project directory, in Claude Code, just describe what you want:

```
> Create a Vela quick app that shows a step counter with a daily goal ring
```

or invoke the skill explicitly:

```
/vela-js-skill:vela-js-skill
```

The workflow will:
1. Confirm your requirement back to you (`y` to proceed, `e` to revise)
2. Ask whether you have a design reference (Figma link/image, or skip)
3. Ask you to choose **Full workflow** (PRD → Design → Code) or **Quick mode** (code only)
4. Run each selected stage, pausing for your `y` / `e` / `n` at every step
5. Write the generated project files into your current working directory, and save the PRD and technical design docs under `.ai-workspace/sessions/<session-id>/`

For a full walkthrough with example output at every step, see [docs/USAGE.md](docs/USAGE.md).

## Workflow reference

| Stage | Name | Output | Precondition | Skippable |
|---|---|---|---|---|
| **S1** | PRD Generation | `01-prd.md` | None | Yes, in Quick mode |
| **S2** | Technical Design | `02-tech-design.md` | S1 complete (or none, in Quick mode) | Yes, in Quick mode |
| **S3** | Code Generation | Project source files | S2 complete (or none, in Quick mode) | Always runs |

Sessions are fully resumable: if Claude Code detects an in-progress session in `.ai-workspace/sessions/` when the skill starts, it offers to resume from the last completed stage rather than starting over.

## Bundled knowledge base

Each stage automatically loads only the knowledge it needs, keeping context usage efficient:

| Domain | File | Purpose |
|---|---|---|
| **Official docs index** | `knowledge/vela-docs-index.md` | 143 official doc pages + external resources; mandatory lookup source |
| Development guide | `knowledge/vela-js-app.md` | Project structure, manifest, components, APIs, best practices |
| Platform constraints | `rules/vela-platform.md` | Component/API whitelist, disallowed dependencies |
| Code quality | `rules/vela-quality.md` | Naming, error handling, resource cleanup |
| Layout rules | `rules/vela-layout.md` | Flexbox layout conventions |
| File format rules | `rules/vela-format.md` | `.ux` file format requirements |
| CSS rules | `rules/vela-css.md` | Styling conventions |
| Project initialization | `rules/project-init.md` | Scaffolding requirements |
| Design-driven development | `rules/vela-design-driven.md` | Turning a design reference into implementation |
| Coding conventions | `rules/vela-coding-convention.md` | General coding standards |
| Figma MCP integration | `rules/vela-figma-mcp.md` | Design export and MCP configuration |
| Component / API quick reference | `prompts/*.prompt.md` | Loaded on demand during code generation |

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for how these pieces fit together.

## Strict workflow enforcement

Models like to skip steps. Vela-JS-Skill makes that hard, in layers:

| Layer | Claude Code | Codex | What it does |
|---|---|---|---|
| **Hard-gate rules G1–G9** in `SKILL.md` | yes | yes | Run the workflow from Step 1 for any Vela task; no project code before S3; only the user's literal `y` advances a checkpoint; verify every API against the docs index; never fake session files; report and roll back your own violations. |
| **Global rules block** | skill only | `~/.codex/AGENTS.md` | Repeats the rules at the agent-instruction level so they apply even before the skill is loaded. |
| **Prompt guard** (`UserPromptSubmit` hook) | yes | no | Detects Vela-related prompts and injects a "you must use the workflow" reminder; offers to resume an existing session. |
| **Write gate** (`PreToolUse` hook) | yes | no | **Blocks** writes to `*.ux` and quick-app `src/manifest.json` (including `Bash` redirects, `sed -i`, `tee`, `cp`, `mv`) until the newest session has reached S3 and, in full mode, `01-prd.md` and `02-tech-design.md` exist. |
| **Code guard** (`PostToolUse` hook) | yes | no | Flags `<icon_font>` and forbidden third-party imports in freshly written `.ux` files so they are fixed immediately. |

On Windows the hooks run through `bash` (Git for Windows' Git Bash, which Claude Code uses on Windows, or WSL). The hooks only act on Vela files. Other projects, and other `manifest.json` files such as browser extensions, are not affected. If a hook cannot parse its input it allows the action rather than blocking your work.

These are guardrails that raise the cost of skipping the process, not a security boundary: a determined model or user can route around them. Details, the temporary opt-out and troubleshooting are in [docs/HOOKS.md](docs/HOOKS.md). The hooks ship with a test suite (`bash tests/test-hooks.sh`).

## Official docs index

`skills/vela-js-skill/knowledge/vela-docs-index.md` lists **143 pages** of the official Vela JS APP documentation (`iot.mi.com/vela/quickapp/en/`), grouped as:

| Section | Pages | Covers |
|---|---|---|
| Site hubs | 6 | Home, tutorials, components, JS API, samples, tools |
| Tutorials / Guide | 50 | Quick start, project structure, `manifest.json`, `.ux` syntax, lifecycle, routing, i18n, multi-screen adaptation, best practices, release, API-level history, FAQ |
| Components | 31 | General specs plus container, basic and form components, each flagged against the platform whitelist |
| JS API | 31 | Basic, network, data, system, security and other `@system.*` modules, flagged Y (whitelisted) or **N** (documented but not allowed without your approval) |
| Tools | 25 | AIoT-IDE, emulator, debugging, `aiot-toolkit`, packaging and release |
| External | 17 | open-vela runtime and docs, official sample apps, `velajs-mcp`, the official AI workflow tutorial |

The skill treats the index as mandatory reading: before using any attribute, event, API method or manifest field it has not already confirmed, it must find the page in the index and read it. Anything it cannot verify is marked `⚠ unverified` in the tech design and the final summary.

Honest status: the index was compiled from the site's navigation on 2026-10-26 and 16 pages were re-fetched successfully on 2026-11-15; the rest could not be re-checked that day. Run `bash tests/check-docs-links.sh` on a normal internet connection to verify every URL.

## Project structure

```
Vela-JS-Skill/
├── .claude-plugin/
│   ├── plugin.json              # Claude Code plugin manifest
│   └── marketplace.json         # Claude Code marketplace manifest
├── .codex-plugin/
│   └── plugin.json              # Codex plugin manifest
├── .agents/plugins/
│   └── marketplace.json         # Codex marketplace manifest
├── hooks/                       # Claude Code enforcement hooks (loaded by the plugin)
│   ├── hooks.json
│   ├── vela-prompt-guard.sh     # UserPromptSubmit: "use the workflow" reminder
│   ├── vela-workflow-gate.sh    # PreToolUse: blocks .ux writes before S3
│   ├── vela-code-guard.sh       # PostToolUse: forbidden content in .ux
│   └── lib.sh
├── codex/
│   └── AGENTS.vela.md           # Mandatory-workflow rules installed into Codex AGENTS.md
├── install/
│   ├── install-codex.ps1        # Codex installer / uninstaller (Windows PowerShell)
│   └── install-codex.sh         # Codex installer / uninstaller (macOS / Linux bash)
├── tests/
│   ├── test-hooks.sh            # Hook behaviour tests
│   └── check-docs-links.sh      # Verifies every URL in the docs index
├── docs/
│   ├── USAGE.md
│   ├── ARCHITECTURE.md
│   └── HOOKS.md
├── skills/
│   └── vela-js-skill/
│       ├── SKILL.md             # Workflow coordinator + hard-gate rules
│       ├── stages/              # S1 / S2 / S3 stage definitions
│       ├── knowledge/           # Dev guide + official docs index
│       ├── rules/               # Platform constraints & conventions
│       ├── prompts/             # On-demand component/API reference
│       └── reference/hooks/     # Optional extra project-level hooks (not auto-loaded)
├── LICENSE
└── README.md
```

## Maintainer guide: publishing and updating this repo

This section is for whoever maintains this repository, not for end users installing the plugin.

**First-time publish:**

```bash
cd Vela-JS-Skill-repo
git init
git add .
git commit -m "Initial release"
git branch -M main
git remote add origin https://github.com/Aser-Mohamed/Vela-JS-Skill.git
git push -u origin main
```

**Shipping an update** (bump the version in `.claude-plugin/plugin.json` first, then):

```bash
git add .
git commit -m "Describe what changed"
git push
```

Anyone who already installed the plugin picks up the change the next time they run `/plugin update vela-js-skill@vela-js-skill`.

## Contributing

Issues and pull requests are welcome — particularly around expanding platform/API coverage in `knowledge/` and `rules/`, or refining the stage prompts in `stages/`. Please open an issue describing the change before submitting larger PRs.

## License

[MIT](LICENSE) © Aser Mohamed / Oreleon Technologies

---

*Vela-JS-Skill is an independent, community-built plugin. It is not affiliated with or endorsed by Xiaomi or Anthropic. "Claude" and "Claude Code" are trademarks of Anthropic, PBC.*
