# terraform/

GCP infrastructure as code for the Portfolio classroom. One env root owns the **shared platform** (network, runner, secret slots, and GKE cluster). Dev vs prod *app* installs live under `../charts/portfolio-web` (`values-dev.yaml` and `values-prod.yaml`), not a second Terraform twin.

## Layout

```text
terraform/
  modules/
    portfolio_network/
    portfolio_secrets/
    portfolio_runner/
    portfolio_gke/     # classroom cluster; gated by enable_gke
  envs/
    platform/        # shared project VPC + runner + demo secret (+ optional GKE)
                     # GCS prefix: terraform/portfolio/dev  (historical name; one notebook)
```

Run every `terraform` command from `envs/platform`, not from this folder.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) ≥ 1.5
- `gcloud` with the `portfolio` configuration active
- Application Default Credentials for laptop work
- State bucket `portfolio-tfstate-e829cadf` (created once; versioning on)

```bash
gcloud auth application-default login
gcloud auth application-default set-quota-project "$(gcloud config get-value project)"
```

## Platform (classroom)

```bash
cd portfolio-infra/terraform/envs/platform
cp terraform.tfvars.example terraform.tfvars   # first time only
# Edit project_id

terraform init
terraform plan    # expect No changes after import/migrate
```

CI plans this env on pull requests via GitHub Actions + Workload Identity Federation as `portfolio-tf-runner`. **Apply is manual only** (`workflow_dispatch` on `terraform-apply.yml`): merge does not change Google by itself.

`enable_gke` defaults to `false` in `ci.auto.tfvars`. Flip it in a reviewed PR when you accept node charges; after merge, run Terraform apply from the Actions tab. Do not leave `portfolio-lab` running overnight unless you intend to pay.

## Soft wall vs hard wall

| Layer | Soft wall (Portfolio classroom) | Hard wall (many companies) |
|---|---|---|
| GCP project | One | Separate project for prod |
| VPC / GKE | One of each (when GKE exists) | Often separate per project |
| Terraform | One platform root | Often one root per project |
| App installs | Namespaces + Helm values (dev / prod) | Same pattern *inside* each project, or stricter |

## Safety

- Do not commit `*.tfstate` or `terraform.tfvars`
- Do not put Neon URLs or passwords in `.tf` files
- Prefer Workload Identity Federation over JSON keys for CI
