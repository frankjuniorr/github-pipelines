#!/usr/bin/env bash
# Turns on Dependabot alerts (which also enable the dependency graph) and Dependabot security updates.
# These are repository settings: the GITHUB_TOKEN of a workflow cannot change them, so run this once
# per new repository with an authenticated `gh` that administers it.
#   scripts/setup-repo-security.sh <owner/repo>
set -euo pipefail

repo="${1:?usage: setup-repo-security.sh <owner/repo>}"
gh api -X PUT "repos/$repo/vulnerability-alerts"
gh api -X PUT "repos/$repo/automated-security-fixes"
echo "$repo: Dependabot alerts and security updates are on"
