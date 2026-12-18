#!/bin/bash
# Keep .agents/skills/ (where Codex looks) in step with .claude/skills/
# (where Claude Code looks, and the one copy you edit).
#
# Each skill folder in .claude/skills/ gets a relative symlink in
# .agents/skills/. Run this after adding, renaming, or removing a skill.
#
#   tools/link-agent-skills.sh          create or refresh the links
#   tools/link-agent-skills.sh --check  exit 1 if any link is missing or stale
#
# Windows: git checks symlinks out as plain text files unless symlinks are
# enabled (git config core.symlinks true, with Developer Mode on). If they
# can't be enabled, run this script with --copy to copy the folders instead.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

mode="${1:-link}"
src=.claude/skills
dst=.agents/skills
status=0

mkdir -p "$dst"

for dir in "$src"/*/; do
  name=$(basename "$dir")
  target="../../$src/$name"
  link="$dst/$name"
  case "$mode" in
    --check)
      if [ ! -L "$link" ] || [ "$(readlink "$link")" != "$target" ]; then
        echo "missing or stale: $link (expected symlink to $target)"
        status=1
      fi
      ;;
    --copy)
      rm -rf "$link"
      cp -R "$dir" "$link"
      ;;
    *)
      rm -rf "$link"
      ln -s "$target" "$link"
      ;;
  esac
done

# Anything in .agents/skills/ with no source in .claude/skills/ is stale.
for link in "$dst"/*; do
  [ -e "$link" ] || [ -L "$link" ] || continue
  name=$(basename "$link")
  if [ ! -d "$src/$name" ]; then
    if [ "$mode" = "--check" ]; then
      echo "stale: $link (no $src/$name)"
      status=1
    else
      rm -rf "$link"
    fi
  fi
done

[ "$mode" = "--check" ] && [ "$status" -eq 0 ] && echo "agent skills in sync"
exit "$status"
