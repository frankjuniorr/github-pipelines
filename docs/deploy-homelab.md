# `deploy-homelab.yml`

Deploys a released image: bumps `image.tag` in `k8s/<app>/values.yaml` of the homelab repository through a pull
request and merges it (Argo CD deploys from `main`). A major version is left open for review. An older or equal
version does nothing.

| Input | Default | Description |
|---|---|---|
| `version` | required | Image tag, `X.Y.Z` |
| `app` | caller repository name | Chart folder under `k8s/` |
| `deploy-repo` | `frankjuniorr/homelab` | Repository with the charts |

**Secret:** `HOMELAB_DEPLOY_TOKEN` (required), a fine-grained token limited to the deploy repository with
contents and pull requests read/write. **Permissions:** none from the caller.

```yaml
  deploy:
    needs: image
    permissions: {}
    uses: frankjuniorr/github-pipelines/.github/workflows/deploy-homelab.yml@v1
    with:
      version: 1.2.3
    secrets:
      HOMELAB_DEPLOY_TOKEN: ${{ secrets.HOMELAB_DEPLOY_TOKEN }}
```
