#!/usr/bin/env bash
# One-line installer for the AI Runtime (macOS/Linux).
#   curl -fsSL https://raw.githubusercontent.com/linhquanggit/AGENTS/main/install.sh | bash
# Clones the runtime (or updates the checkout ~/.claude/ai-runtime already points at),
# then wires ~/.claude (symlink + managed block + read scope + SessionStart hook).
# Re-running updates to the latest main and re-wires.
set -euo pipefail

REPO="${AI_RUNTIME_REPO:-https://github.com/linhquanggit/AGENTS.git}"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
LINK="$CLAUDE_DIR/ai-runtime"
DEST="${AI_RUNTIME_DIR:-$HOME/.local/share/ai-runtime}"

say() { printf '\033[1;36m==>\033[0m %s\n' "$1"; }
die() { printf '\033[1;31mError:\033[0m %s\n' "$1" >&2; exit 1; }

command -v git >/dev/null 2>&1 || die "git is required. Install it first (macOS: xcode-select --install)."

# Already wired to a git checkout (a dev clone or an earlier run of this script) → update that one in place.
if [ -L "$LINK" ] && [ -d "$LINK/.git" ]; then
  DEST="$(cd "$LINK" && pwd -P)"
elif [ -L "$LINK" ]; then
  say "~/.claude/ai-runtime points at a non-git copy (old Homebrew install) — switching to a git checkout."
  say "The old copy is no longer used; remove it with: brew uninstall ai-runtime"
fi

if [ -d "$DEST/.git" ]; then
  say "Updating runtime at $DEST…"
  git -C "$DEST" pull --ff-only \
    || say "Could not fast-forward (local changes?) — keeping the current checkout as is."
elif [ -e "$DEST" ]; then
  die "$DEST exists but is not a git checkout. Remove it, or set AI_RUNTIME_DIR to another path, then retry."
else
  say "Cloning runtime into $DEST…"
  mkdir -p "$(dirname "$DEST")"
  git clone --depth 1 "$REPO" "$DEST"
fi

say "Wiring ~/.claude…"
bash "$DEST/bin/ai-runtime" install

echo
say "Done. Current state:"
bash "$DEST/bin/ai-runtime" status
echo
say "Open a new agent session in any project — you should see [AI_RUNTIME_LOADED · global · <Profile>]."
