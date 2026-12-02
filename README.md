# portfolio-infra

Infrastructure, Kubernetes packaging, and observability dashboards for [https://anadi.space](https://anadi.space). Separate from the Next.js app (`Portfolio`) and the CDC analytics stack (`portfolio-data`).

Layout follows a standard platform pattern: **one Terraform root for the shared Google Cloud platform**, **one Helm chart installed per namespace (`learn-dev` and `learn-prod`)**, and **Dashboards as Code** for Grafana Cloud.

| Folder | Responsibility |
|---|---|
| `terraform/envs/platform` | Shared GCP project resources: custom VPC, Workload Identity runners, Google Secret Manager slots, and optional GKE cluster (`enable_gke`) |
| `terraform/modules/` | Reusable modules (`portfolio_network`, `portfolio_secrets`, `portfolio_runner`, `portfolio_gke`) |
| `charts/portfolio-web/` | Complete Helm chart (`Deployment`, `Service`, `Ingress` with Cloudflare Origin TLS, `ExternalSecret`) plus `values-dev.yaml` (`dev.anadi.space`) and `values-prod.yaml` (`anadi.space`) |
| `k8s/external-secrets/` | `ClusterSecretStore` connecting External Secrets Operator on GKE to Google Secret Manager |
| `grafana/` | Importable 6-panel Grafana Cloud dashboard JSON (`anadi-space-production-health.json`) |

## Soft wall (this classroom)

```text
One GCP project
  └── one custom VPC + GKE cluster (portfolio-lab, gated by enable_gke)
        ├── namespace learn-dev   <- Helm + ExternalSecret (dev.anadi.space)
        └── namespace learn-prod  <- Helm + ExternalSecret (anadi.space)

Terraform owns the cloud underneath: VPC, IAM / Workload Identity, GKE, and Secret Manager slots.
Environment differences (hostnames, replica counts, secret prefixes) live in Helm values + GitHub Actions.
```

Companies that require a **hard wall** give production its own GCP project, VPC, and cluster. We teach both patterns in the curriculum while running a soft wall (and sleeping GKE with `enable_gke = false` when idle) to keep cloud spend minimal.

## Companion lessons on `anadi.space`

- [Chapter 12: Cloud accounts, networks, and secrets](https://anadi.space/learn/engineering/platform-cloud)
- [Chapter 13: Helm, Git, and CI/CD](https://anadi.space/learn/engineering/helm-git-cicd)
- [Chapter 14: CDN, DNS, and the edge](https://anadi.space/learn/engineering/cdn-edge)
- [Chapter 15: Monitoring and observability](https://anadi.space/learn/engineering/observability)

## Reproduce in your own GCP project

The live state bucket, Workload Identity bindings, and GKE cluster belong to the author's GCP project. To run these labs yourself, fork this repository and point `project_id` and backend state at your own free-tier GCP project:

```bash
cd terraform/envs/platform
cp terraform.tfvars.example terraform.tfvars
# set your own project_id
terraform init
terraform plan
```

See [`terraform/README.md`](terraform/README.md) for details.
