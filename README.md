# portfolio-infra

Ops home for the Portfolio classroom cloud path. **Private** GitHub repo for now. Separate from the Next app (`Portfolio`) and analytics (`portfolio-data`), same shape as a company infra repo.

| Folder | Job today | Grows into |
|---|---|---|
| `terraform/` | Modules + `envs/dev` + `envs/prod`, GCS remote state | GKE, External Secrets |
| `charts/` | Empty placeholder | Helm charts |
| `argocd/` | Empty placeholder | Argo CD Application manifests |

## Company shape (short)

1. **Shared modules** under `terraform/modules/`
2. **One env folder per blast radius** (`envs/dev`, `envs/prod`) with its own GCS state **prefix**
3. **GitHub Actions** plans on PR and applies on `main` (dev) as `portfolio-tf-runner` via **Workload Identity Federation** (no JSON key)
4. Laptop ADC / impersonation remains for bootstrap and break-glass

Classroom uses **one GCP project** for both env folders; companies usually give prod its own project (and usually its own VPC and cluster). Here **dev** owns `portfolio-vpc`; **prod** keeps modules off (`enable_network = false`) so CI can still plan that root without creating a second network in the shared project.

Lesson walkthrough: [platform-cloud](https://github.com/anadi2311/portfolio) Learn lesson *After the gcloud path: Terraform* / Practice lab infrastructure as code.

## Quick start (dev)

```bash
cd terraform/envs/dev
cp terraform.tfvars.example terraform.tfvars
# set project_id
terraform init
terraform plan
```

See [`terraform/README.md`](terraform/README.md) for details.

## CI auth

- Workload Identity Pool: `github-pool`
- Provider: `github-provider`
- Service account: `portfolio-tf-runner@project-e829cadf-c283-4627-9fd.iam.gserviceaccount.com`
- Bound to repository: `anadi2311/portfolio-infra`
