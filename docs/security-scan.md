# security-scan.yml

Runs [gitleaks](https://github.com/gitleaks/gitleaks) over the full history and
[Trivy](https://trivy.dev) over the file system. See [`examples/ci.yml`](../examples/ci.yml).

| | |
|---|---|
| Permissions | `contents: read`, `security-events: write` |
| Inputs | `gitleaks`, `trivy` (default `true`), `trivy-skip-dirs`, `trivy-severity` (default `HIGH,CRITICAL`) |
| Secrets | none |
| Outputs | none |

- Trivy results are uploaded to code scanning (category `trivy-fs`), which private repositories only
  have with GitHub Advanced Security.
- Only vulnerabilities with a fix available fail the run.
- Accept a finding with a `.trivyignore` (or `.gitleaksignore`) in the caller repository, with a
  comment explaining why.
