# AI Runtime

**A shared, token-efficient runtime that routes any coding agent — Claude Code, Gemini CLI, Codex — through consistent conventions, rules, and skills.**

Install it once per machine and *every* agent session in *every* project auto-loads the right profile, follows your rules, and routes each request to a purpose-built skill — no per-project setup.

```sh
curl -fsSL https://raw.githubusercontent.com/linhquanggit/AGENTS/main/install.sh | bash
```

That's it — one line clones the runtime, wires `~/.claude`, and verifies. Open a new session in any project and you'll see the marker `[AI_RUNTIME_LOADED · global · <Profile>]` — the runtime is live. Re-run it anytime to update.

**Windows (PowerShell, needs [git](https://git-scm.com/download/win)):**
```powershell
irm https://raw.githubusercontent.com/linhquanggit/AGENTS/main/install.ps1 | iex
```

---

## Why

Coding agents forget your conventions, re-derive the same decisions, and behave differently in every project. This runtime fixes that by putting one shared brain behind all of them:

- 🎯 **Profile-based** — the right ruleset auto-selects per project (Unity vs. anything else). Add a profile per domain.
- 🪶 **Token-efficient first** — one shared `AI/Core/Rules.md` + two small profile files load per session; skills are inline contracts; everything else is pulled in on demand.
- 🧠 **Self-improving** — agents record durable lessons to `knowledge/learnings/` and read them before acting.
- ✅ **Guardrailed** — effort tiers (T0–T3) and approval classes decide when to plan, ask first, and verify.
- 🌐 **Machine-wide** — one install wires `~/.claude` so every project routes through it automatically.

---

## How it works

```
New session ──► ~/.claude/CLAUDE.md + SessionStart hook
                        │
                        ▼
              AGENTS.md  (Runtime Selector)
                        │  picks a profile
          ┌─────────────┴─────────────┐
          ▼                           ▼
     AI/Unity/                    AI/Common/
   (Unity C# projects)        (everything else)
          │                           │
          ▼                           ▼
   load context/  ─►  scan learnings/  ─►  route to one skill  ─►  execute
```

1. **Select** — `AGENTS.md` picks a profile: **Unity** if the project has `Assets/` + `ProjectSettings/`, else **Common**.
2. **Load** — `AI/Core/Rules.md` (effort tiers + gates) + the profile's `context/` files.
3. **Recall** — grep `knowledge/learnings/INDEX.md` for the task's keywords.
4. **Route + tier** — pick one skill contract in `Workflows.md` and an effort tier (T0–T3) that decides plan/approval/verify.
5. **Execute** — follow that skill's procedure, opening the minimum source files.

A **SessionStart hook** injects this directive into every new session, so the agent reliably loads the runtime instead of hoping it remembers to.

---

## Profiles

Each profile under `AI/<Profile>/` has its own `AGENTS.md` + `context/` + `skills/` + `knowledge/`, on top of the shared `AI/Core/Rules.md`. Task types are short contracts in `context/Workflows.md`; only long procedures get a file in `skills/`.

| Profile | When it's used | Workflows |
|---|---|---|
| **Common** | Language-agnostic default for any project | `bug` · `brainstorm` · `feature` · `refactor` · `migrate` · `review` · `test` · `explain` · `optimize` · `learn` |
| **Unity** | Unity C# projects (`Assets/` + `ProjectSettings/`) | the same ten, plus `advisory` · `perception` |

> Add a sibling folder per new domain — each mirrors the same layout and plugs in automatically.

---

## Repository layout

```
AGENTS/
├── AGENTS.md            # Runtime selector — picks a profile, defers to it
├── CLAUDE.md            # Claude Code bootstrap (points at AGENTS.md)
├── GEMINI.md            # Gemini CLI bootstrap (points at AGENTS.md)
├── AI/
│   ├── Core/Rules.md    # tiers, permissions, output shape — shared by every profile
│   ├── Common/          # language-agnostic profile
│   │   ├── context/     #   Rules.md (every task) · Conventions.md · Workflows.md (only when writing/reviewing code)
│   │   ├── skills/      #   long procedures only (learn)
│   │   └── knowledge/   #   deep reference + learnings/ (pulled in on demand)
│   └── Unity/           # Unity profile — same layout (skills: learn, perception)
├── bin/ai-runtime       # install / uninstall / status / update CLI (+ ai-runtime.ps1 for Windows)
├── install.sh / .ps1    # one-line installers
├── muse-bridge/         # Musude — local app that runs plans with Claude Code + Muse (see its README)
├── INSTALL.md           # full install guide
└── SOURCES.md           # repos studied to improve this runtime
```

---

## Install & manage

Full guide in **[INSTALL.md](INSTALL.md)**. Quick reference:

```sh
ai-runtime install      # wire ~/.claude: symlink + managed block + read scope + SessionStart hook
ai-runtime status       # show what's wired
ai-runtime update       # git pull
ai-runtime uninstall    # remove everything it added
```

**From your own checkout:**

```sh
git clone https://github.com/linhquanggit/AGENTS.git
cd AGENTS && ./bin/ai-runtime install
```

---

## Self-improvement

The runtime gets smarter as you use it:

- The `learn` / `unity-learn` skill captures a durable lesson whenever something non-obvious is discovered (always asks first).
- Lessons land in `knowledge/learnings/`, indexed by `INDEX.md`.
- Every task **greps** the learnings index before acting and **proposes** a new entry when something reusable turns up — so mistakes aren't repeated across sessions or projects.

---

## Conventions

- **Language** — agents respond in **Vietnamese** by default; code, APIs, and identifiers stay unchanged.
- **Verification** — the first response of each session is prefixed with `[AI_RUNTIME_LOADED · global · <Profile>]`.
- **Sources** — repos studied to improve this runtime are logged in **[SOURCES.md](SOURCES.md)**.

---

<sub>Built to make every coding-agent session consistent, cheap on tokens, and a little smarter than the last.</sub>
