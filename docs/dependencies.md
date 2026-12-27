# `dependencies.yml`

Validates the caller's Renovate config (failing when there is none) and, on pull requests, blocks new
vulnerable dependencies (`dependency-review`).

| | |
|---|---|
| Inputs | `renovate-config` (default `renovate.json`), `fail-on-severity` (default `high`) |
| Secrets | none |
| Permissions | `contents: read`, `pull-requests: write` |

```yaml
  dependencies:
    permissions:
      contents: read
      pull-requests: write
    uses: frankjuniorr/github-pipelines/.github/workflows/dependencies.yml@v1
```

## Private repositories

The dependency review is skipped, since on private repositories it needs the paid GitHub Advanced
Security. The Renovate config is still validated.

## Repository settings

The dependency review needs the dependency graph. It comes with Dependabot alerts, which a workflow
cannot enable. Once per repository:

```sh
scripts/setup-repo-security.sh <owner/repo>
```
