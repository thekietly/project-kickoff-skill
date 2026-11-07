#!/usr/bin/env bash
# Usage: scaffold.sh <project-dir> [--team]
# Copies the kickoff templates into place without overwriting existing files,
# and records what it created in <project-dir>/.kickoff-manifest for check-placeholders.sh.
set -euo pipefail

target=${1:?usage: scaffold.sh <project-dir> [--team]}
team=${2:-}
src="$(cd "$(dirname "$0")/../assets/templates" && pwd)"
mkdir -p "$target"
target="$(cd "$target" && pwd)"
manifest="$target/.kickoff-manifest"
touch "$manifest"

place() {
  local from=$1 to=$2
  if [ -e "$target/$to" ]; then
    echo "kept     $to"
  else
    mkdir -p "$(dirname "$target/$to")"
    cp "$src/$from" "$target/$to"
    echo "$to" >> "$manifest"
    echo "created  $to"
  fi
}

place CLAUDE.md CLAUDE.md
(cd "$src" && find docs agents skills scripts github -type f ! -name CODEOWNERS | sort) | while read -r f; do
  case $f in
    agents/*) place "$f" ".claude/$f" ;;
    skills/*) place "$f" ".claude/$f" ;;
    github/*) place "$f" ".github/${f#github/}" ;;
    *)        place "$f" "$f" ;;
  esac
done
[ "$team" = "--team" ] && place github/CODEOWNERS .github/CODEOWNERS
chmod +x "$target"/scripts/*.sh 2>/dev/null || true

marker="# --- project-kickoff ---"
if ! grep -qxF "$marker" "$target/.gitignore" 2>/dev/null; then
  { echo "$marker"; cat "$src/gitignore-additions.txt"; } >> "$target/.gitignore"
  echo "appended .gitignore"
fi
grep -qxF ".kickoff-manifest" "$target/.gitignore" || echo ".kickoff-manifest" >> "$target/.gitignore"

echo
echo "Not copied: README-folder-map.md (merge into README.md by hand)."
echo "Next: fill placeholders, delete sections that don't apply, run check-placeholders.sh and pin-actions.sh."
