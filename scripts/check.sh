#!/usr/bin/env bash
# Validate the Skill repo. Rules: CLAUDE.md.
#   scripts/check.sh                   structure checks only
#   scripts/check.sh --staged          + CHANGELOG check on staged files (pre-commit hook)
#   scripts/check.sh --range A..B      + CHANGELOG check on a commit range (GitHub Action)
set -uo pipefail

cd "$(dirname "$0")/.."
errors=0
fail() { echo "✗ $*" >&2; errors=$((errors + 1)); }

# Read one frontmatter field from a SKILL.md (between the first two '---' lines).
field() {
  awk -v key="$2" '
    NR == 1 && $0 != "---" { exit }
    NR > 1 && $0 == "---"  { exit }
    NR > 1 && index($0, key ":") == 1 {
      sub("^" key ":[[:space:]]*", ""); gsub(/^["'\'']|["'\'']$/, ""); print; exit
    }' "$1"
}

names=()
skills=()
while IFS= read -r file; do
  rel="${file#skills/}"
  # 1. Layout: skills/<category>/<name>/SKILL.md
  if [[ ! "$rel" =~ ^[a-z0-9-]+/[a-z0-9-]+/SKILL\.md$ ]]; then
    fail "$file: must be skills/<category>/<name>/SKILL.md (kebab-case)"
    continue
  fi
  dir="${rel%/SKILL.md}"
  folder="${dir#*/}"
  name="$(field "$file" name)"
  description="$(field "$file" description)"
  # 2. name matches folder
  [[ "$name" == "$folder" ]] || fail "$file: frontmatter name '$name' must equal folder name '$folder'"
  # 3. description present
  [[ -n "$description" ]] || fail "$file: frontmatter needs a description"
  names+=("$folder")
  skills+=("$dir")
done < <(find skills -name SKILL.md -type f 2>/dev/null | sort)

# 4. Unique names across categories
if ((${#names[@]})); then
  for dup in $(printf '%s\n' "${names[@]}" | sort | uniq -d); do
    fail "skill name '$dup' is used in more than one category"
  done
fi

# 5. targets.txt: every skill exactly once, every line points to a real skill
listed="$(grep -vE '^[[:space:]]*(#|$)' targets.txt 2>/dev/null | awk '{print $1}')"
if ((${#skills[@]})); then
  for s in "${skills[@]}"; do
    count="$(grep -cx "$s" <<<"$listed")"
    [[ "$count" == 1 ]] || fail "targets.txt: '$s' must appear exactly once (found $count)"
  done
fi
while IFS= read -r s; do
  [[ -z "$s" || -f "skills/$s/SKILL.md" ]] || fail "targets.txt: '$s' is not a skill in skills/"
done <<<"$listed"

# 6. CHANGELOG.md must change whenever a skill changes
changed=""
case "${1:-}" in
  --staged) changed="$(git diff --cached --name-only)" ;;
  --range)  changed="$(git diff --name-only "$2")" ;;
esac
if [[ -n "$changed" ]] && grep -q '^skills/' <<<"$changed" && ! grep -qx 'CHANGELOG.md' <<<"$changed"; then
  fail "skills/ changed but CHANGELOG.md did not: add a dated line"
fi

if ((errors)); then
  echo "check.sh: $errors problem(s)" >&2
  exit 1
fi
echo "check.sh: OK (${#skills[@]} skills)"
