# Vela-JS-Skill

**Three skills that make Claude Code (and OpenAI Codex) accurate at building Xiaomi Vela quick apps (小米 Vela 快应用 / VelaJS) for wearables — framework knowledge, optimization, and multi-screen UI design.**

**Repository:** [github.com/Aser-Mohamed/Vela-JS-Skill](https://github.com/Aser-Mohamed/Vela-JS-Skill)

Plain skills, no forced workflow: your agent loads them when they fit, and you can call any of them by name. No hooks, no session files, no checkpoints.

| Skill | Use it for |
|---|---|
| `vela-js-skill` | The VelaJS framework: `.ux` pages, `manifest.json`, `@system.*` APIs, components, styles, builds. Bundles a 143-page official docs index, platform rules and cheat sheets. |
| `vela-optimize` *(optional)* | Faster startup, smoother lists and animation, lower memory and battery, smaller `.rpk` — quick scan, full audit, apply, measure. |
| `vela-ui-design` *(optional)* | Layout and element construction, working animations, and adaptation for round watches (Xiaomi Watch S4), capsule bands (Band 9/10), rectangular bands (Band 8/9 Pro) and the large rectangular REDMI Watch. |

---

## Table of contents

- [Why this exists](#why-this-exists)
- [The three skills](#the-three-skills)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Install on OpenAI Codex](#install-on-openai-codex)
- [Quick start](#quick-start)
- [Upgrading from 1.x](#upgrading-from-1x)
- [Bundled knowledge base](#bundled-knowledge-base)
- [Official docs index](#official-docs-index)
- [Project structure](#project-structure)
- [Maintainer guide: publishing and updating this repo](#maintainer-guide-publishing-and-updating-this-repo)
- [Contributing](#contributing)
- [License](#license)

---

## Why this exists

Building a Xiaomi Vela quick app means working inside a fairly narrow, well-defined platform: a specific component set, a specific `.ux` file format, Flexbox-only layout, and an API surface that doesn't tolerate guesswork borrowed from web or React Native conventions. Left to general-purpose reasoning, an LLM will happily invent APIs and layout patterns that don't exist on the platform.

Vela-JS-Skill solves this by giving the agent a **bundled, platform-accurate knowledge base** and a habit of looking things up in the official docs instead of guessing — and, when you want it, dedicated skills for performance and for multi-screen UI.

## The three skills

### `vela-js-skill` — framework skill
Loaded when you build, change, debug or ask about a Vela quick app. It tells the agent to infer the project context, look up any component, attribute, API or manifest field in `knowledge/vela-docs-index.md` before using it, follow the platform rules in `rules/`, and say what it could not verify. Optional PRD / tech-design / coding playbooks live in `playbooks/` — used only if you ask for a structured process.

### `vela-optimize` — optimization (your choice of depth)
Modes: **quick scan** (default, read-only), **full audit** (report, then waits for your approval), **apply** (approved items, one at a time), **measure** (before/after), **topic dive** (lists, images, animation, memory, size, battery, startup). Every technique is classified SUPPORTED / UNDOCUMENTED / UNSUPPORTED with doc proof, every finding is labelled MEASURED / CONFIRMED BY CODE / HYPOTHESIS, and unmeasured gains are reported as "not measured". The guide in `skills/vela-optimize/reference/optimization-guide.md` was checked against the official memory, business, tips, list and `for` pages (2026-12-02).

### `vela-ui-design` — UI, animation, multi-screen
Screen profiles from the official design page (S4 466×466 round; Band 9 192×490 and Band 10 212×520 capsule; Band 8/9 Pro 336×480 rect; REDMI Watch 5 432×514 large rect), a strategy for choosing one, two or three designs, layout and element patterns, and an animation guide containing the exact supported `@keyframes` / `transition` property tables (e.g. `transform` is allowed in keyframes but **not** in `transition-property`; keyframes need explicit 0% and 100%; `cubic-bezier` x values within 0–1).

## How to use them

Describe the task, or name the skill: *"use vela-optimize to audit my app"*, *"adapt this page for the S4 and Band 10 with vela-ui-design"*. In Claude Code the slash form is `/vela-js-skill:vela-optimize` etc.

## Features

- **Regular skills, nothing forced** — no hooks, no gates, no mandatory stages; use only what you need.
- **Official docs index** — all 143 pages of the official VelaJS docs indexed, with a "look it up, don't guess" habit for every API, component and manifest field.
- **Platform knowledge** — component/API whitelists, layout, `.ux` format, CSS, naming and error-handling rules, dev guide and cheat sheets.
- **Optimization** — verified memory, list, image, `static`, lifecycle and package-size rules plus audit/report templates.
- **Multi-screen UI design** — circle, capsule, rect and large-rect strategies with real device data from the official pages.
- **Working animations** — only properties the platform actually supports, with a validation checklist.
- **Optional playbooks and Figma** — PRD / tech-design / coding templates and Figma MCP guidance when you want them.
- **Claude Code and Codex** — one repository, two install paths, the same three skills.

## Requirements

| Requirement | Notes |
|---|---|
| [Claude Code](https://claude.com/product/claude-code) *(primary target)* | The skill is built and tested for Claude Code and distributed as a Claude Code plugin. It is not a standalone application. |
| [OpenAI Codex](https://developers.openai.com/codex) *(optional)* | Supported as a second target. Needs a Codex-capable OpenAI plan; billing is separate from Anthropic. See [Install on OpenAI Codex](#install-on-openai-codex). |
| An Anthropic account with access to Claude Code | Available through a [Claude Pro, Max, Team, or Enterprise plan](https://claude.com/pricing), or through the [Anthropic API](https://docs.claude.com) with billing enabled. All model access and usage is provided directly by Anthropic. |
| **Recommended model: an Opus-class model (e.g. Claude Opus 5.5)** | Optimization audits and multi-screen design involve many small, interdependent decisions against a constrained platform API; a stronger model makes fewer mistakes there. Sonnet-class models work well for simpler apps. On Codex, use the strongest model your plan offers. |
| Xiaomi `aiot-toolkit` (for building/running the generated project) | Only needed once you're ready to compile and deploy the generated `.ux` project to a device or simulator — not required to use the skill itself. |
| *(Optional)* A Figma MCP connector | Needed only if you want to drive generation from a Figma design rather than a text description. |

## Installation

Vela-JS-Skill (all three skills) is distributed through its own Claude Code plugin marketplace, hosted directly in this repository. No separate download, build step, or manual file copying is required — everything below happens from inside Claude Code itself.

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

You should see `vela-js-skill` listed as installed and enabled. Run `/skills` and confirm `vela-js-skill`, `vela-optimize` and `vela-ui-design` appear.

### Step 5 — Try it

In any project directory:

```
/vela-js-skill:vela-js-skill
```

or just describe what you want in plain language (e.g. *"Create a Vela quick app that shows a step counter"*) — Claude Code loads the skill when it fits. See [Quick start](#quick-start).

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

The same skill runs on Codex. There are two ways to install it.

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

Both installers copy the three skills for **all your projects** (and nothing else — no `AGENTS.md` changes):

| What | Where (Windows / macOS-Linux) |
|---|---|
| `vela-js-skill`, `vela-optimize`, `vela-ui-design` | `%USERPROFILE%\.agents\skills\` / `~/.agents/skills/` |

Then start a new Codex session, run `/skills` to confirm the three skills are listed, and use `$vela-js-skill`, `$vela-optimize`, `$vela-ui-design` or just describe a Vela task.

| Variant | Windows (PowerShell) | macOS / Linux |
|---|---|---|
| One project only (run from the project root) | `... install-codex.ps1 -Project` | `bash install/install-codex.sh --project` |
| Preview without changing anything | `... install-codex.ps1 -DryRun` | `bash install/install-codex.sh --dry-run` |
| Remove it (add the project flag for a project install) | `... install-codex.ps1 -Uninstall` | `bash install/install-codex.sh --uninstall` |
| Update after a `git pull` | run the installer again (it is idempotent) | run the installer again |

(`...` stands for `powershell -ExecutionPolicy Bypass -File install\`.) Upgrading from 1.x? See [docs/UPGRADING.md](docs/UPGRADING.md).

> **WSL note:** running the `.sh` installer inside WSL installs into the *Linux* home directory. If Codex runs natively on Windows, use the PowerShell installer so the files land in your Windows profile.

### Option B — Codex plugin marketplace

```bash
codex plugin marketplace add Aser-Mohamed/Vela-JS-Skill
codex plugin add vela-js-skill@vela-js-skill
```

This installs all three skills through Codex's plugin system (nothing is written to `AGENTS.md`).

## Quick start

In any Vela project, ask in plain language:

```
> Create a Vela quick app that shows a step counter with a daily goal ring
> Use vela-optimize to audit this app and show me the top 10 issues
> Adapt the home page for Xiaomi Watch S4, Band 10 and REDMI Watch 5 (vela-ui-design)
```

The agent works directly, looks up APIs in the docs index, and tells you what it could not verify. More examples in [docs/USAGE.md](docs/USAGE.md).

## Upgrading from 1.x

2.0 removes the forced PRD → design → code workflow, the session files, and all hooks. `vela-js-skill` is now a regular skill; the old S1/S2/S3 stage files survive as optional `playbooks/`.

| Where you installed | Upgrade |
|---|---|
| Claude Code | `/plugin update vela-js-skill@vela-js-skill`, then restart Claude Code |
| Codex, installer script | `git pull`, re-run the installer (`install\install-codex.ps1` on Windows, `bash install/install-codex.sh` elsewhere), start a new Codex session. It replaces the skill folder, adds the two new skills and removes the old managed block from `AGENTS.md` |
| Codex, plugin marketplace | re-add the marketplace and reinstall; nothing to remove from `AGENTS.md` |

Full steps, manual cleanup of the old `AGENTS.md` block, verification and rollback: **[docs/UPGRADING.md](docs/UPGRADING.md)**.

## Bundled knowledge base

The skills load only the knowledge a task needs, keeping context small:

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
| Component / API quick reference | `prompts/*.prompt.md` | Loaded on demand |
| Optimization guide + audit templates | `skills/vela-optimize/` | Verified rules, PERF_AUDIT / PERF_REPORT templates |
| Screen profiles, strategy, layout, animation | `skills/vela-ui-design/reference/` | Device data, multi-screen design, supported animation properties |

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for how these pieces fit together.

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

Before using any attribute, event, API method or manifest field it is unsure about, the skill looks the page up in the index and reads it; anything it cannot verify is flagged as unverified.

Honest status: the index was compiled from the site's navigation on 2026-10-26 and 16 pages were re-fetched successfully on 2026-11-15; the rest could not be re-checked that day. Run `bash tests/check-docs-links.sh` on a normal internet connection to verify every URL.

## Project structure

```
Vela-JS-Skill/
├── .claude-plugin/{plugin.json,marketplace.json}   # Claude Code plugin + marketplace
├── .codex-plugin/plugin.json                       # Codex plugin manifest
├── .agents/plugins/marketplace.json                # Codex marketplace
├── install/{install-codex.sh,install-codex.ps1}    # Codex installers (all three skills)
├── tests/check-docs-links.sh                       # Verifies every URL in the docs index
├── docs/{USAGE.md,ARCHITECTURE.md,UPGRADING.md}
├── skills/
│   ├── vela-js-skill/        # framework skill
│   │   ├── SKILL.md
│   │   ├── knowledge/        # dev guide + official docs index
│   │   ├── rules/            # platform constraints & conventions
│   │   ├── prompts/          # component/API cheat sheets
│   │   └── playbooks/        # optional PRD / tech-design / coding templates
│   ├── vela-optimize/        # optional optimization skill
│   │   ├── SKILL.md
│   │   ├── reference/optimization-guide.md
│   │   └── templates/        # DISCOVERY, DOC_NOTES, PAGE_INVENTORY, PERF_AUDIT, PERF_REPORT
│   └── vela-ui-design/       # optional UI / animation / multi-screen skill
│       ├── SKILL.md
│       └── reference/        # screen-profiles, multi-screen-strategy, layout-patterns, animation-guide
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

**Shipping an update** (bump the version in `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json` first, then):

```bash
git add .
git commit -m "Describe what changed"
git push
```

Anyone who already installed the plugin picks up the change the next time they run `/plugin update vela-js-skill@vela-js-skill`.

## Contributing

Issues and pull requests are welcome — particularly around expanding platform/API coverage in `knowledge/` and `rules/`, device data in `skills/vela-ui-design/`, and verified optimization rules. Please open an issue describing the change before submitting larger PRs.

## License

[MIT](LICENSE) © Aser Mohamed / Oreleon Technologies

---

*Vela-JS-Skill is an independent, community-built plugin. It is not affiliated with or endorsed by Xiaomi or Anthropic. "Claude" and "Claude Code" are trademarks of Anthropic, PBC.*
