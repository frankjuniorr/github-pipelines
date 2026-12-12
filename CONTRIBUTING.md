# Contributing

## Flow

Changes go through a pull request into `main`. The `actionlint` check must pass before merging.

Commits follow [Conventional Commits](https://www.conventionalcommits.org/).

## Conventions

- **Names:** kebab-case for files, actions, inputs and outputs.
- **Workflows:** reusable workflows live directly in `.github/workflows/` (GitHub does not allow
  subfolders) and are triggered by `workflow_call`.
- **Actions:** one folder per composite action, `actions/<name>/action.yml`.
- **Scripts:** keep them inside the action that runs them and call them through
  `${{ github.action_path }}`. A reusable workflow checks out the caller's repository, not this one.
- **Internal references:** use the full path
  (`frankjuniorr/github-pipelines/actions/<name>@<ref>`). `./` points to the caller's checkout.
- **Permissions:** start from `permissions: {}` and grant per job only what is needed.
- **Pinning:** third-party actions are pinned by commit SHA (with a version comment), container
  images by digest.
- **Secrets:** declare them explicitly under `workflow_call.secrets`.
- **Documentation:** every component ships with its inputs, outputs, secrets, permissions and a
  usage example.

## Versioning

The repository is versioned as a whole with [SemVer](https://semver.org), released with
`just release X.Y.Z`.

- `vX.Y.Z` tags are immutable (enforced by a tag ruleset).
- `v1` moves to the newest `1.x.y` release.
- **Breaking change** (major): removing or renaming a component, input or output; adding a required
  input or secret; requiring a new permission from the caller. Mark the commit with `!` or a
  `BREAKING CHANGE:` footer.
- **Minor:** a new component or a new optional input.
- **Patch:** fixes and dependency updates that keep the contract.
