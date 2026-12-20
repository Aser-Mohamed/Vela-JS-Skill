# Troubleshooting

## Claude Code

**"Marketplace not found"** — check the spelling: `/plugin marketplace add Aser-Mohamed/Vela-JS-Skill`, then try again.

**Skills don't show in `/skills`** — run `/plugin` and check that `vela-js-skill` is installed and enabled. Then restart Claude Code.

**The agent doesn't use the skill** — ask for it by name: `Use vela-js-skill to ...`, `Use vela-optimize to ...`, `Use vela-ui-design to ...`.

**I updated but see old behavior** — run `/plugin update vela-js-skill@vela-js-skill` and restart Claude Code.

## Codex

**`git clone` says "destination path already exists"** — a folder with that name is already there, and the next commands would run inside the *old* copy. Clone into a new name instead:
```powershell
git clone https://github.com/Aser-Mohamed/Vela-JS-Skill.git Vela-JS-Skill-new
cd Vela-JS-Skill-new
```

**"install-codex.ps1 does not exist"** — you are in the wrong folder. Run `dir install` — you should see `install-codex.ps1`. If not, `cd` into the folder you cloned.

**Don't run it from `C:\WINDOWS\system32`** — open a normal PowerShell and run `cd $HOME` first.

**Check that you got the latest version** (should print `True` twice):
```powershell
Test-Path skills\vela-optimize
Test-Path skills\vela-ui-design
```

**Skills don't show in `/skills`** — start a **new** Codex session after installing.

**"running scripts is disabled"** — use the full command exactly as shown: `powershell -ExecutionPolicy Bypass -File install\install-codex.ps1`.

**Installed inside WSL but Codex runs on Windows** — the Linux installer puts files in the Linux home folder. Use the PowerShell installer instead.

**Codex keeps asking me to approve steps (y/e/n)** — you have an old copy installed. Run the installer again (it replaces the old files and removes an old block from `AGENTS.md`), then open a new session. If the old text is still in `~/.codex/AGENTS.md` (Windows: `%USERPROFILE%\.codex\AGENTS.md`), delete everything from `<!-- BEGIN vela-js-skill` to `<!-- END vela-js-skill -->`.

## Antigravity

**Skills don't show up** — restart Antigravity (CLI: `/skills reload`) and open **Customizations** to see the active skills. Details and folders: [ANTIGRAVITY.md](ANTIGRAVITY.md).

**Same clone/folder mistakes as Codex** — see the Codex section above; the commands are the same with `install-antigravity`.

## The agent's result

**It used an API that doesn't exist** — ask: `Check that API in the official Vela docs and tell me if it's verified.` The docs index is in `skills/vela-js-skill/knowledge/vela-docs-index.md`.

**The layout is cut off on round or capsule screens** — ask `vela-ui-design` to fix the safe area. The official docs give no exact margins, so test on a device and tell the agent what you see.

**An animation does nothing** — only some properties can be animated (`opacity`, `width`, `height`, `background-color`, `transform` in keyframes). Ask the agent to check against the animation rules.

**Optimization claims "faster"** — it should say "not measured" unless you measured on a device. Simulator speed is not real-device speed.

Still stuck? Open an issue: https://github.com/Aser-Mohamed/Vela-JS-Skill/issues
