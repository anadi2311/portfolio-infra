# portfolio-infra

Ops home for the Portfolio classroom cloud path. Separate from the Next app (`Portfolio`) and analytics (`portfolio-data`). Layout follows a common company pattern: **one Terraform root for the shared platform**, then **Helm / Argo for app installs** (dev and prod on the same cluster).

| Folder | Job today | Grows into |
|---|---|---|
| `terraform/envs/platform` | One GCP project: VPC, runner SA, Secret Manager slots | GKE pointer, more IAM |
| `terraform/modules/` | Shared building blocks | Same |
| `charts/` | Placeholders for Learn installs | `values-dev` / `values-prod` namespaces |
| `argocd/` | Empty placeholder | Argo CD Applications per install |

## Soft wall (this classroom)

```text
One GCP project
  └── one VPC (+ later one GKE)
        ├── namespace learn-dev   ← Helm / Argo (practice)
        └── namespace learn-prod  ← Helm / Argo (readers)

Terraform owns the cloud under that: network, IAM, secret *slots*.
App env split (dev vs prod URLs, DB URLs) lives in charts + CI, not a second empty TF folder.
```

Companies that need a **hard wall** give prod its own GCP project (often its own VPC and cluster). We teach that option in the Learn lesson; we do not stand up a second project on free credits.

## Company shape (short)

1. **Shared modules** under `terraform/modules/`
2. **One platform env** (`envs/platform`) with GCS remote state
3. **GitHub Actions** plans on PR and applies on `main` as `portfolio-tf-runner` via **Workload Identity Federation**
4. Laptop ADC / impersonation for bootstrap and break-glass
5. **charts/** + **argocd/** for installing Learn more than once on the shared cluster ([Helm, Git, and CI/CD](https://github.com/anadi2311/portfolio) lesson)

Lesson walkthrough: [platform-cloud](https://github.com/anadi2311/portfolio) Learn lesson *After the gcloud path: Terraform*.

## Quick start (platform)

```bash
cd terraform/envs/platform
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
