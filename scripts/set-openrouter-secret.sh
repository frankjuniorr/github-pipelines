#!/usr/bin/env bash
# Copy the OpenRouter key from 1Password to the OPENROUTER_API_KEY secret of each repository that
# calls the shared release workflow. Also use it to rotate the key.
#
# Usage: scripts/set-openrouter-secret.sh [owner/repo ...]   (default: discover the repositories)
set -euo pipefail

OP_ITEM="${OP_ITEM:-Openrouter}"
OP_FIELD="${OP_FIELD:-Api Key - Github Release}"

calls_release() {
  local path
  for path in $(gh api "repos/$1/contents/.github/workflows" -q '.[].path' 2>/dev/null); do
    if gh api "repos/$1/contents/$path" -H 'Accept: application/vnd.github.raw' 2>/dev/null \
      | grep -E 'uses: +[^ ]+/github-pipelines/\.github/workflows/release\.yml@' >/dev/null; then
      return 0
    fi
  done
  return 1
}

discover() {
  local owner repo
  owner="$(gh api user --jq .login)"
  echo "$owner/github-pipelines"
  for repo in $(gh repo list "$owner" --no-archived --limit 200 --json nameWithOwner -q '.[].nameWithOwner'); do
    if calls_release "$repo"; then echo "$repo"; fi
  done
}

repos=("$@")
if [[ ${#repos[@]} -eq 0 ]]; then
  mapfile -t repos < <(discover)
fi

key="$(op item get "$OP_ITEM" --fields "label=$OP_FIELD" --reveal)"
[[ -n "$key" ]] || { echo "error: empty key in 1Password item '$OP_ITEM'" >&2; exit 1; }

for repo in "${repos[@]}"; do
  printf '%s' "$key" | gh secret set OPENROUTER_API_KEY -R "$repo"
done
