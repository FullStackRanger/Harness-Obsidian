#!/usr/bin/env bash
# install.sh — wire this vault's slash commands into Claude Code.
# Idempotent: safe to re-run. Symlinks vault commands so edits stay in sync.
set -euo pipefail

VAULT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$VAULT_DIR/.claude/commands"
DEST="${CLAUDE_COMMANDS_DIR:-$HOME/.claude/commands}"

echo "▸ Vault:            $VAULT_DIR"
echo "▸ Command source:   $SRC"
echo "▸ Global commands:  $DEST"
echo

mkdir -p "$DEST"

linked=0
for f in "$SRC"/*.md; do
  name="$(basename "$f")"
  target="$DEST/$name"

  # Skip if an identical symlink already points here.
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$f" ]; then
    echo "  = $name (already linked)"
    continue
  fi

  # Back up a real file that would be clobbered.
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.bak.$(date +%s)"
    echo "  ! $name existed → backed up"
  fi

  ln -sfn "$f" "$target"
  echo "  + $name"
  linked=$((linked + 1))
done

echo
echo "✓ Linked/updated $linked command(s)."
echo "  In Claude Code (run from the vault root): /wiki-ingest, /wiki-query,"
echo "  /adr, /debrief, /project"
echo
echo "Tip: project-scoped commands also work — running Claude Code from inside"
echo "the vault picks up ./.claude/commands automatically, no symlink needed."
