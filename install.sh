#!/usr/bin/env bash
# Link every skill in this repo into one or more agents' skill folders.
# Links (not copies), so `git pull` updates the installed skills.
set -euo pipefail

usage() {
  cat <<USAGE
Usage: ./install.sh [--claude] [--codex] [--dir PATH]... [--copy] [--uninstall]

  --claude      install into ~/.claude/skills
  --codex       install into ~/.codex/skills
  --dir PATH    install into any other agent's skills folder
  --copy        copy the folders instead of linking them
  --uninstall   remove the skills this repo installed from the chosen folders
USAGE
}

repo="$(cd "$(dirname "$0")" && pwd)"
targets=(); mode=link; action=install
while [ $# -gt 0 ]; do
  case "$1" in
    --claude) targets+=("$HOME/.claude/skills") ;;
    --codex) targets+=("$HOME/.codex/skills") ;;
    --dir) shift; targets+=("${1:?--dir needs a path}") ;;
    --copy) mode=copy ;;
    --uninstall) action=uninstall ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
  shift
done
[ ${#targets[@]} -gt 0 ] || { usage; exit 1; }

skills=()
while IFS= read -r f; do skills+=("$(dirname "$f")"); done \
  < <(find "$repo/skills" -mindepth 3 -maxdepth 3 -name SKILL.md | sort)

for t in "${targets[@]}"; do
  mkdir -p "$t"
  for s in "${skills[@]}"; do
    name="$(basename "$s")"; dest="$t/$name"
    if [ "$action" = uninstall ]; then
      if [ -L "$dest" ] || [ -d "$dest" ]; then rm -rf "$dest"; echo "removed  $dest"; fi
      continue
    fi
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
      echo "skipped  $dest (a folder with this name already exists; remove it first)"; continue
    fi
    rm -f "$dest"
    if [ "$mode" = copy ]; then cp -R "$s" "$dest"; else ln -s "$s" "$dest"; fi
    echo "${mode}ed   $dest"
  done
done
