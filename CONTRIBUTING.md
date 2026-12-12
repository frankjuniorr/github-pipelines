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
