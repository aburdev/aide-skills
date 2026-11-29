#!/usr/bin/env bash
# Print the code state: one short ID for the code in the work tree, with the changes that are not committed.
#
#   code-state.sh [project folder]
#
# The same code gives the same ID. A change to any code file gives a new ID.
# Files that are not code do not count: specs/, architecture/, design/, the agent and skill folders
# (.claude/, .agents/, .codex/) and the project instructions files (CLAUDE.md, AGENTS.md).
# Ignored files (.gitignore) do not count.
#
# The script does not change the work tree, the index or the history. It only adds objects to the git object store.

set -euo pipefail

cd "${1:-.}"
root="$(git rev-parse --show-toplevel)"
cd "$root"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
export GIT_INDEX_FILE="$tmp_dir/index"

if git rev-parse --verify -q HEAD >/dev/null; then
  git read-tree HEAD
fi
git add -A -- . \
  ':(exclude)specs' ':(exclude)architecture' ':(exclude)design' \
  ':(exclude).claude' ':(exclude).agents' ':(exclude).codex' \
  ':(exclude)CLAUDE.md' ':(exclude)AGENTS.md'
git rm -r -q --cached --ignore-unmatch -- \
  specs architecture design .claude .agents .codex CLAUDE.md AGENTS.md >/dev/null

git write-tree | cut -c1-12
