# github-pipelines

[![Validate](https://github.com/frankjuniorr/github-pipelines/actions/workflows/validate.yml/badge.svg)](https://github.com/frankjuniorr/github-pipelines/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Single source of truth for the reusable GitHub Actions workflows, composite actions and pipeline
scripts used across my repositories. Consumer repositories call these instead of keeping their own
copies.

## Catalog

| Component | Type | Purpose | Status |
|---|---|---|---|
| [`release.yml`](docs/release.md) | reusable workflow | GitHub Release from a SemVer tag, notes by git-cliff | available |
| [`lint.yml`](docs/lint.md) | reusable workflow | hadolint and actionlint | available |
| [`security-scan.yml`](docs/security-scan.md) | reusable workflow | gitleaks and Trivy | available |
| [`docker-publish.yml`](docs/docker-publish.md) | reusable workflow | Multi-arch image build, scan, SBOM and signing | available |
| [`deploy-homelab.yml`](docs/deploy-homelab.md) | reusable workflow | Bump an app chart in the homelab repository and merge | available |
| [`dependencies.yml`](docs/dependencies.md) | reusable workflow | Renovate config validation and dependency review | available |
| `ci-go.yml` | reusable workflow | Go vet, lint, tests and vulnerability check | planned |

Each published component documents its inputs, outputs, secrets and permissions here or in
[`docs/`](docs/), with a usage example in [`examples/`](examples/).

Call a component by its major tag (`@v1`) or by commit SHA. See
[versioning](CONTRIBUTING.md#versioning).

## Layout

```
.github/workflows/   reusable workflows (workflow_call) and this repository's own CI
actions/<name>/      composite actions (action.yml) and the scripts they run
renovate/            shared Renovate presets
examples/            caller workflows ready to copy
docs/                component documentation
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
