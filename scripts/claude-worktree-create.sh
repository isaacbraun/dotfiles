#!/usr/bin/env bash
# Claude Code WorktreeCreate hook. Print only the worktree path to stdout.
set -euo pipefail

input=$(cat)
name=$(jq -er '.name' <<<"$input")
cwd=$(jq -er '.cwd' <<<"$input")

top=$(git -C "$cwd" rev-parse --show-toplevel)
dest="$(dirname "$top")/$(basename "$top")-$name"

git -C "$top" twig new -b "$name" "$dest" HEAD >&2
echo "$dest"
