#!/usr/bin/env bash
# Claude Code WorktreeRemove hook. Keep dirty and locked worktrees.
set -euo pipefail

path=$(jq -er '.worktree_path')
common=$(git -C "$path" rev-parse --path-format=absolute --git-common-dir)
git --git-dir="$common" twig remove "$path" >&2
