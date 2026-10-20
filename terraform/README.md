# terraform/

GCP infrastructure as code for the Portfolio classroom. Layout matches a company infra repo (shared modules + per-env roots + GCS remote state).

## Layout

```text
terraform/
  modules/           # shared building blocks
    portfolio_network/
    portfolio_secrets/
    portfolio_runner/
  envs/
    dev/             # classroom / non-prod — state prefix terraform/portfolio/dev
    prod/            # separate state prefix; modules off until a real prod project
```

Run every `terraform` command from an **env directory** (`envs/dev` or `envs/prod`), not from this folder.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) ≥ 1.5
- `gcloud` with the `portfolio` configuration active
- Application Default Credentials for laptop work
- State bucket `portfolio-tfstate-e829cadf` (created once; versioning on)

```bash
gcloud auth application-default login
gcloud auth application-default set-quota-project "$(gcloud config get-value project)"
```

## Dev (classroom)

```bash
cd portfolio-infra/terraform/envs/dev
cp terraform.tfvars.example terraform.tfvars   # first time only
# Edit project_id

terraform init
terraform plan    # expect No changes after import/migrate
```

CI applies this env via GitHub Actions + Workload Identity Federation as `portfolio-tf-runner`.

## Prod vs dev (isolation)

| Layer | Classroom today | Typical company next step |
|---|---|---|
| State | Separate GCS prefixes (`…/dev`, `…/prod`) | Same, often per project |
| Modules | Same code; prod flags off | Same code; prod flags on in a **second project** |
| VPC / GKE | One VPC from **dev**; no second cluster in Terraform | Separate VPC + cluster per env project |

Classroom `ci.auto.tfvars` / `terraform.tfvars` keep `enable_network = false` on prod so we do not duplicate the shared-project VPC.

```bash
cd portfolio-infra/terraform/envs/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
```

## Safety

- Do not commit `*.tfstate` or `terraform.tfvars`
- Do not put Neon URLs or passwords in `.tf` files
- Prefer Workload Identity Federation over JSON keys for CI
