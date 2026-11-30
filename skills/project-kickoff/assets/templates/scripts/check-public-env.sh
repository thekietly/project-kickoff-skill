#!/usr/bin/env bash
set -euo pipefail

# NEXT_PUBLIC_* values are inlined into the client bundle (docs/design/07-infrastructure.md)
pattern='NEXT_PUBLIC_[A-Z0-9_]*(SECRET|TOKEN|PASSWORD|PRIVATE|API_KEY|DATABASE|DSN)'

# Exact names that are public by design, separated by |. Empty by default. Give each a reason, e.g.:
# - NEXT_PUBLIC_FIREBASE_API_KEY: Firebase web config is meant for the browser; restrict it by HTTP referrer.
allowed=''

hits=$(git grep -noE "$pattern" -- ':!scripts/check-public-env.sh' || true)
if [ -n "$allowed" ] && [ -n "$hits" ]; then
  hits=$(printf '%s\n' "$hits" | grep -vE ":(${allowed})$" || true)
fi

if [ -n "$hits" ]; then
  echo "Secret-looking NEXT_PUBLIC_ variable names found:"
  echo "$hits"
  exit 1
fi
echo "No secret-looking NEXT_PUBLIC_ names."
