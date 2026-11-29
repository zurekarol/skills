#!/usr/bin/env bash
# Install or list Own skills. See CLAUDE.md and docs/adr/0001.
#   ./skills.sh install   install every skill from targets.txt (from this local clone)
#   ./skills.sh list      global skills + every project folder in targets.txt
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
TARGETS="$REPO/targets.txt"
AGENTS=(universal claude-code)

# Prints "<category>/<name><TAB><target>" for every non-comment line.
targets() {
  grep -vE '^[[:space:]]*(#|$)' "$TARGETS" | sed -E 's/^([^[:space:]]+)[[:space:]]+/\1\t/'
}

cmd_install() {
  git -C "$REPO" config core.hooksPath .githooks
  local skill target
  while IFS=$'\t' read -r skill target; do
    local src="$REPO/skills/$skill"
    [[ -f "$src/SKILL.md" ]] || { echo "✗ $skill: no $src/SKILL.md" >&2; exit 1; }
    if [[ "$target" == "global" ]]; then
      echo "→ $skill  (global)"
      npx -y skills add "$src" -g -a "${AGENTS[@]}" -y </dev/null
    else
      [[ -d "$target" ]] || { echo "✗ $skill: project folder not found: $target" >&2; exit 1; }
      echo "→ $skill  ($target)"
      (cd "$target" && npx -y skills add "$src" -a "${AGENTS[@]}" -y </dev/null)
    fi
  done < <(targets)
}

cmd_list() {
  echo "=== Global ==="
  npx -y skills list -g </dev/null
  local dir
  while IFS= read -r dir; do
    echo
    echo "=== Project: $dir ==="
    (cd "$dir" && npx -y skills list </dev/null)
  done < <(targets | cut -f2 | grep -vx global | sort -u)
}

case "${1:-}" in
  install) cmd_install ;;
  list)    cmd_list ;;
  *) echo "usage: $0 install|list" >&2; exit 2 ;;
esac
