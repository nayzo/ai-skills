#!/usr/bin/env bash
# Smoke test: create, list and copy-env in a throwaway repository.
set -euo pipefail
script="$(cd "$(dirname "$0")/.." && pwd)/git-worktree/worktree-manager.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
git init -q -b main repo
cd repo
git -c user.email=ci@example.com -c user.name=ci commit -q --allow-empty -m init
echo "APP_ENV=test" > .env
HOME="$tmp" bash "$script" create feat/PROJ-1/demo >/dev/null
test -d .worktrees/feat/PROJ-1/demo || { echo "worktree not created"; exit 1; }
test -f .worktrees/feat/PROJ-1/demo/.env || { echo ".env not copied"; exit 1; }
listing=$(HOME="$tmp" bash "$script" list)
grep -q 'feat/PROJ-1/demo' <<<"$listing" || { echo "worktree not listed"; exit 1; }
echo "smoke test passed"
