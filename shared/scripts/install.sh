#!/usr/bin/env bash
# Copy the skills of one aide plugin into a project, for one tool.
#
#   install.sh --tool codex|claude [--force] <project folder>
#   install.sh --link <project folder>
#
# --tool codex   The skill files go to <project>/.agents/skills/<name>. Codex reads them there.
# --tool claude  The skill files go to <project>/.claude/skills/<name>. Claude Code reads them there.
#   The script writes real files, not links, so the project works on macOS, Linux and Windows.
#   The team commits the folder.
# --force  Replace aide skills that are already in the project. Changes made to them are lost.
# --link   For the development of the aide skills: both folders get absolute links to the skills
#          of all plugins in this repo (plugins/*/skills).
#
# The install skill that holds this script (for example aide-install) is not copied or linked.
# The source of this script is shared/scripts/install.sh. Each plugin has a copy in its install skill.

set -euo pipefail

usage() {
  echo "Usage: $0 --tool codex|claude [--force] <project folder>" >&2
  echo "       $0 --link <project folder>" >&2
  exit 2
}

force=0
link=0
tool=""
project=""
while [ $# -gt 0 ]; do
  case "$1" in
    --tool) [ $# -ge 2 ] || usage; tool="$2"; shift ;;
    --force) force=1 ;;
    --link) link=1 ;;
    -*) usage ;;
    *) [ -z "$project" ] || usage; project="$1" ;;
  esac
  shift
done
[ -n "$project" ] || usage
if [ "$link" -eq 1 ]; then
  [ -z "$tool" ] || usage
else
  case "$tool" in
    codex|claude) ;;
    *) usage ;;
  esac
fi
[ -d "$project" ] || { echo "No such folder: $project" >&2; exit 1; }

install_skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skills_dir="$(dirname "$install_skill_dir")"
project="$(cd "$project" && pwd)"

case "$skills_dir/" in
  "$project"/*) echo "The project folder contains the aide skills. Choose another project." >&2; exit 1 ;;
esac

# Copy: the skills of this plugin. Link: the skills of all plugins next to this plugin.
if [ "$link" -eq 1 ]; then
  sources=("$(dirname "$(dirname "$skills_dir")")"/*/skills/aide-*/)
else
  sources=("$skills_dir"/aide-*/)
fi

installed=0
skipped=0

# Put $2 (a folder to copy, or a link target) at path $1.
place() {
  local dest="$1" what="$2" kind="$3"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$force" -eq 0 ]; then
      echo "Skip (exists): $dest"
      skipped=$((skipped + 1))
      return
    fi
    rm -rf "$dest"
  fi
  if [ "$kind" = "copy" ]; then
    cp -R "$what" "$dest"
  else
    ln -s "$what" "$dest"
  fi
  echo "Installed: $dest"
  installed=$((installed + 1))
}

if [ "$link" -eq 1 ]; then
  dirs=("$project/.agents/skills" "$project/.claude/skills")
elif [ "$tool" = "codex" ]; then
  dirs=("$project/.agents/skills")
else
  dirs=("$project/.claude/skills")
fi

for dir in "${dirs[@]}"; do
  mkdir -p "$dir"
  for src in "${sources[@]}"; do
    src="${src%/}"
    name="$(basename "$src")"
    [ -f "$src/scripts/install.sh" ] && continue
    if [ "$link" -eq 1 ]; then
      place "$dir/$name" "$src" link
    else
      place "$dir/$name" "$src" copy
    fi
  done
done

echo "Done: $installed installed, $skipped skipped."
