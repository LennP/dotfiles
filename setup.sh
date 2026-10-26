#!/bin/sh
set -eu

REPO_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd -P)
AGENTS_FILE="$REPO_DIR/AGENTS.md"

if [ ! -f "$AGENTS_FILE" ]; then
  printf 'Error: AGENTS.md not found in %s\n' "$REPO_DIR" >&2
  exit 1
fi

ensure_link() {
  source_file=$1
  destination=$2
  mkdir -p "$(dirname "$destination")"

  if [ -L "$destination" ]; then
    current_target=$(readlink "$destination")
    if [ "$current_target" = "$source_file" ]; then
      printf 'Already linked: %s\n' "$destination"
    else
      printf 'Warning: %s is already a symlink to %s; leaving it unchanged.\n' "$destination" "$current_target" >&2
    fi
  elif [ -e "$destination" ]; then
    printf 'Warning: %s already exists; leaving it unchanged.\n' "$destination" >&2
  else
    ln -s "$source_file" "$destination"
    printf 'Linked: %s -> %s\n' "$destination" "$source_file"
  fi
}

ensure_link "$AGENTS_FILE" "$HOME/.codex/AGENTS.md"
ensure_link "$AGENTS_FILE" "$HOME/.claude/CLAUDE.md"
ensure_link "$AGENTS_FILE" "$HOME/.config/opencode/AGENTS.md"
