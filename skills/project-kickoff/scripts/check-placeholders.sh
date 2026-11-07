#!/usr/bin/env bash
# Usage: check-placeholders.sh <project-dir>
# Lists unfilled {{…}} template placeholders in files scaffold.sh created.
# GitHub expressions (${{ … }}) are ignored. Exits 1 if any remain.
set -euo pipefail

target=${1:?usage: check-placeholders.sh <project-dir>}
manifest="$target/.kickoff-manifest"
[ -f "$manifest" ] || { echo "no $manifest; run scaffold.sh first" >&2; exit 2; }

found=0
while read -r f; do
  [ -f "$target/$f" ] || continue
  if grep -nE '(^|[^$])\{\{' "$target/$f" | sed "s|^|$f:|"; then found=1; fi
done < "$manifest"

if [ $found = 1 ]; then
  echo "Fill or delete each line above. Intended literal braces (e.g. an AI rule about {{placeholders}}) may stay." >&2
  exit 1
fi
echo "No placeholders left."
