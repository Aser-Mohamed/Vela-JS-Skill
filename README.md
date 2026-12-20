# Vela-JS-Skill

**Teach your AI coding agent to build Xiaomi Vela quick apps (VelaJS) for watches and bands — correctly.**

Works with [Claude Code](https://claude.com/product/claude-code), [OpenAI Codex](https://developers.openai.com/codex) and [Google Antigravity](https://antigravity.google). Free and open source (MIT).

## What you get

Three skills. Your agent picks the right one by itself, or you can ask for one by name.

| Skill | What it does | When |
|---|---|---|
| **vela-js-skill** | Knows the VelaJS framework: `.ux` files, `manifest.json`, `@system.*` APIs, components, styles. Looks things up in a 143-page index of the official docs instead of guessing. | Any time you build or fix a Vela app |
| **vela-optimize** | Finds and fixes slow startup, laggy lists, memory use, and big `.rpk` size. Shows you the findings first and only changes what you approve. | "Make my app faster / smaller" |
| **vela-ui-design** | Designs screens for round watches (Xiaomi Watch S4), capsule bands (Band 9 / 10), rectangular bands (Band 8 / 9 Pro) and the large REDMI Watch 5. Adds animations that the platform actually supports. | "Make this look good on every screen" |

Nothing is forced. No extra steps, no approvals, no hidden rules.

---

## Install

Pick your tool: [Claude Code](#option-1--claude-code) · [Codex](#option-2--codex) · [Antigravity](#option-3--google-antigravity)

### Option 1 — Claude Code

Open Claude Code and run these two commands, one at a time:

```
/plugin marketplace add Aser-Mohamed/Vela-JS-Skill
/plugin install vela-js-skill@vela-js-skill
```

Check it worked: type `/skills`. You should see `vela-js-skill`, `vela-optimize` and `vela-ui-design`.

### Option 2 — Codex

You need [Git](https://git-scm.com/downloads). Open a normal terminal in your user folder (on Windows: PowerShell, **not** "Run as administrator").

**Windows (PowerShell):**

```powershell
cd $HOME
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git
cd Vela-JS-Skill
powershell -ExecutionPolicy Bypass -File install\install-codex.ps1
```

**Mac / Linux:**

```bash
cd ~
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git
cd Vela-JS-Skill
bash install/install-codex.sh
```

Then start a **new** Codex session and type `/skills` to confirm.

### Option 3 — Google Antigravity

Same steps as Codex, with the Antigravity installer:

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

Restart Antigravity and check **Customizations → Skills**. Want your *other* Claude Code / Codex skills in Antigravity too? One command does it — see **[docs/ANTIGRAVITY.md](docs/ANTIGRAVITY.md)**.

---

## Use it

Just talk to your agent. Copy, paste, and change the details:

```
Create a Vela quick app that shows a step counter with a daily goal ring.
```
```
Use vela-optimize to scan my app and show the top 10 problems. Don't change anything yet.
```
```
Use vela-ui-design to adapt my home page for Xiaomi Watch S4, Band 10 and REDMI Watch 5.
```
```
Add a pulse animation to the heart icon. Only use animation properties the platform supports.
```

More ready-made prompts: **[docs/PROMPTS.md](docs/PROMPTS.md)**.

## Supported screens

| Screen | Example devices | Size |
|---|---|---|
| Round | Xiaomi Watch S4 | 466 × 466 |
| Capsule | Xiaomi Band 9 / Band 10 | 192 × 490 / 212 × 520 |
| Rectangular | Xiaomi Band 8 Pro / 9 Pro | 336 × 480 |
| Large rectangular | REDMI Watch 5 | 432 × 514 |

Numbers come from the official Vela docs. Always test on a real device.

## Update

- **Claude Code:** `/plugin update vela-js-skill@vela-js-skill`, then restart Claude Code.
- **Codex / Antigravity:** open the `Vela-JS-Skill` folder, run `git pull`, then run the install command again.

## Uninstall

- **Claude Code:** `/plugin uninstall vela-js-skill@vela-js-skill`
- **Codex (Windows):** `powershell -ExecutionPolicy Bypass -File install\install-codex.ps1 -Uninstall`
- **Codex (Mac / Linux):** `bash install/install-codex.sh --uninstall`
- **Antigravity:** same as Codex, but with `install-antigravity.ps1` / `install-antigravity.sh`

## Something not working?

See **[docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)**.

## Good to know

- A stronger model gives better results on big tasks (an Opus-class model is recommended); smaller models are fine for simple apps.
- You need an account for your agent: Claude Code runs on a Claude plan or Anthropic API account, Codex on an OpenAI plan, Antigravity on a Google account.
- The docs index was built from the official site; not every page has been re-checked. Developers can run `bash tests/check-docs-links.sh` to test the links.

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE) © Aser Mohamed / Oreleon Technologies

*Independent community project. Not affiliated with or endorsed by Xiaomi, Anthropic or OpenAI.*
