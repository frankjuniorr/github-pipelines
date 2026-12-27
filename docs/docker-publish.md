# docker-publish.yml

Builds an image, tests and scans it, publishes it to GHCR with SBOM and SLSA provenance, then signs
it with cosign (keyless) and attests it. See
[`examples/docker-publish.yml`](../examples/docker-publish.yml).

## Contract

| | |
|---|---|
| Permissions | `contents: read`; to publish also `packages: write`, `id-token: write`, `attestations: write` |
| Secrets | none (uses the workflow token) |
| Outputs | `image`, `digest` (empty without push), `version` |

| Input | Default | |
|---|---|---|
| `image` | `owner/repo` of the caller | name under `ghcr.io` |
| `context` | `.` | |
| `dockerfile` | `<context>/Dockerfile` | |
| `platforms` | `linux/amd64` | comma-separated; add `linux/arm64` if the image needs it |
| `build-args` | | one `KEY=value` per line |
| `labels` | | extra or overriding labels, one `key=value` per line |
| `tags` | see below | [metadata-action](https://github.com/docker/metadata-action) rules |
| `smoke-test` | | command run before publishing, image name in `$IMAGE` |
| `scan-severity` | `HIGH,CRITICAL` | |
| `scan-fail` | `true` | `false` only reports |
| `push` | `true` | `false` builds, tests and scans only (pull requests) |

Default tags: `X.Y.Z` and `X.Y` on a version tag, `sha-<commit>` always, and `latest` on a stable
version tag or on the default branch.

Only the `linux/amd64` build is tested and scanned. Only fixable vulnerabilities block, and a
`.trivyignore` in the caller repository accepts a finding.

## Private repositories

Images of a private repository get the SBOM and the BuildKit provenance, but are **not** signed or
attested: GitHub artifact attestations are not available for private repositories on a personal
account, and keyless cosign would record the repository name in the public transparency log.

## Verifying an image

The certificate identity is this shared workflow, which any repository can call, so **always check
the calling repository too**:

```sh
cosign verify ghcr.io/OWNER/IMAGE:TAG \
  --certificate-identity-regexp '^https://github\.com/frankjuniorr/github-pipelines/\.github/workflows/docker-publish\.yml@' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-github-workflow-repository OWNER/REPO

gh attestation verify oci://ghcr.io/OWNER/IMAGE:TAG --repo OWNER/REPO \
  --signer-workflow frankjuniorr/github-pipelines/.github/workflows/docker-publish.yml
```
