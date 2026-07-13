# CST8918-A09 — Husky and GitHub Actions

CI/CD pipeline for an Azure infrastructure-as-code (Terraform) project, using Husky pre-commit hooks and GitHub Actions to validate Terraform formatting, syntax, and linting.

## Structure

- `infrastructure/` — Terraform script that provisions an Azure resource group and storage account.
- `.husky/pre-commit` — Pre-commit hook that runs `terraform fmt -check`, `terraform validate`, and `tflint` against the `infrastructure/` folder.
- `.github/workflows/action-terraform-verify.yml` — GitHub Actions workflow that runs on pull requests targeting `main`/`master`:
  - `validate`: checks `terraform fmt` on added/modified `.tf` files.
  - `terraform-validate`: runs `terraform init` and `terraform validate` on the `infrastructure/` folder.

## Local setup

```sh
npm install
```

Husky is installed as a dev dependency and wires up the git hooks via the `prepare` script.

## Requirements for the pre-commit hook

- [Terraform](https://developer.hashicorp.com/terraform/install)
- [TFLint](https://github.com/terraform-linters/tflint)
