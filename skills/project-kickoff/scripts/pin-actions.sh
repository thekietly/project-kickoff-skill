#!/usr/bin/env bash
# Usage: pin-actions.sh <project-dir> [min-age-days]
# Re-pins every `uses: owner/repo@…` in .github/workflows to the full commit SHA of
# the newest stable release at least min-age-days old (default 7). Needs gh signed in.
# Review the printed changes: a new major version can rename inputs.
set -euo pipefail

target=${1:?usage: pin-actions.sh <project-dir> [min-age-days]}
min_age_days=${2:-7}
cutoff=$(( $(date +%s) - min_age_days * 86400 ))
cd "$target/.github/workflows"

grep -hoE 'uses: [A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(/[A-Za-z0-9_./-]+)?@[^ ]+' ./*.yml \
  | sed -E 's/^uses: //; s/@.*//' | sort -u | while read -r action; do
  repo=$(echo "$action" | cut -d/ -f1-2)
  tag=$(gh api "repos/$repo/releases?per_page=30" --jq \
    "[.[] | select(.draft|not) | select(.prerelease|not) | select((.published_at|fromdateiso8601) < $cutoff)][0].tag_name")
  if [ -z "$tag" ] || [ "$tag" = null ]; then
    echo "SKIP     $action: no stable release older than $min_age_days days" >&2
    continue
  fi
  sha=$(gh api "repos/$repo/commits/$tag" --jq .sha)
  esc=$(printf '%s' "$action" | sed 's/[.]/\\./g')
  perl -pi -e "s{uses: $esc\@\S+( #[^\n]*)?}{uses: $action\@$sha # $tag}g" ./*.yml
  echo "pinned   $action -> $tag ($sha)"
done
