# lint.yml

Lints the caller's workflows with [actionlint](https://github.com/rhysd/actionlint) and its
Dockerfiles with [hadolint](https://github.com/hadolint/hadolint). See
[`examples/ci.yml`](../examples/ci.yml).

| | |
|---|---|
| Permissions | `contents: read` |
| Inputs | `actionlint` (default `true`), `hadolint-dockerfiles` (default `Dockerfile`, empty skips), `hadolint-config` |
| Secrets | none |
| Outputs | none |

A `.hadolint.yaml` or `.github/actionlint.yaml` in the caller repository is picked up.
