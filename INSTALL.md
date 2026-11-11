# Install

The AI Runtime installs once per machine and every agent session routes through it.

## macOS / Linux — one line

```sh
curl -fsSL https://raw.githubusercontent.com/linhquanggit/AGENTS/main/install.sh | bash
```
Requires `git`. This clones the runtime into `~/.local/share/ai-runtime` (override with `AI_RUNTIME_DIR`), wires `~/.claude` (symlink + managed block + read scope + SessionStart hook), and prints the resulting state. Re-run it anytime to update to the latest `main` and re-wire. If `~/.claude/ai-runtime` already points at a git checkout, that checkout is updated in place instead.

Installed earlier through Homebrew? Re-run the line above — it switches `~/.claude/ai-runtime` to the git checkout — then `brew uninstall ai-runtime`.

## Windows — PowerShell

One line (requires [git](https://git-scm.com/download/win)):
```powershell
irm https://raw.githubusercontent.com/linhquanggit/AGENTS/main/install.ps1 | iex
```
This clones the runtime into `%USERPROFILE%\.claude\ai-runtime` and wires `~/.claude` (managed block + read scope + SessionStart hook). Re-run anytime to update. The managed clone is hard-reset to `origin/main` on update — don't hand-edit it.

## From your own checkout (any OS)

```sh
git clone https://github.com/linhquanggit/AGENTS.git
cd AGENTS
./bin/ai-runtime install      # links ~/.claude/ai-runtime -> this checkout
./bin/ai-runtime update       # git pull --ff-only
```
Windows:
```powershell
powershell -ExecutionPolicy Bypass -File .\bin\ai-runtime.ps1 install   # junction (no admin needed), not a symlink
powershell -ExecutionPolicy Bypass -File .\bin\ai-runtime.ps1 status
```

## Manage

- `ai-runtime status` — show what's wired.
- `ai-runtime update` — pull the latest runtime for all projects at once.
- `ai-runtime uninstall` — remove the link, managed block, read scope and hooks. The checkout itself is left in place; delete it by hand if you no longer want it.

(`ai-runtime` here means `~/.claude/ai-runtime/bin/ai-runtime`, or `bin\ai-runtime.ps1` on Windows.)

After install, open Claude Code in any project: it auto-loads `~/.claude/CLAUDE.md`, which routes through the runtime and selects a profile (Unity if `Assets/`+`ProjectSettings/`, else Common).
