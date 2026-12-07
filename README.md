# portfolio-infra

Infrastructure as code for [anadi.space](https://anadi.space): Terraform for Google Cloud, a Helm chart for Kubernetes, and a Grafana Cloud dashboard.

> **Status: reference material.** In December 2026 production moved from Google Kubernetes Engine to Vercel to stop paying for idle compute. The GKE cluster was torn down and the Google Cloud project was deleted. The code here is kept as a complete, working example for the cloud, CI/CD, edge and observability lessons. The bonus lesson [Moving off GKE to Vercel](https://anadi.space/learn/engineering/move-to-vercel) explains why, and the order the teardown ran in.

## What is inside

| Path | Contents |
|---|---|
| [`terraform/envs/platform`](terraform/envs/platform) | One Terraform root for the shared platform: a custom VPC, a Workload Identity runner for GitHub Actions, Secret Manager slots, and an optional GKE cluster (`enable_gke`) |
| [`terraform/modules`](terraform/modules) | Reusable modules: `portfolio_network`, `portfolio_secrets`, `portfolio_runner`, `portfolio_gke` |
| [`charts/portfolio-web`](charts/portfolio-web) | Helm chart for the Next.js app: Deployment, Service, Ingress with Cloudflare Origin TLS, and an ExternalSecret, with `values-dev.yaml` and `values-prod.yaml` |
| [`k8s`](k8s) | `ClusterSecretStore` connecting External Secrets Operator to Google Secret Manager |
| [`grafana`](grafana) | Importable production health dashboard (golden signals) |
| [`.github/workflows`](.github/workflows) | `terraform plan` on pull requests and `terraform apply` from `main`, authenticated with Workload Identity Federation (no long-lived keys) |

## Design

```text
One GCP project
  └── one custom VPC
        └── GKE cluster (gated by enable_gke)
              ├── namespace learn-dev   ← Helm release, dev.anadi.space
              └── namespace learn-prod  ← Helm release, anadi.space

Terraform owns the cloud: network, IAM and Workload Identity, GKE, Secret Manager slots.
Helm values own the environment differences: hostnames, replicas, secret prefixes.
```

This is a **soft wall**: dev and prod share a project and a cluster and are separated by namespace. Companies that need a hard wall give production its own project, network and cluster. The lessons cover both. A soft wall plus `enable_gke = false` while idle kept the classroom cheap.

## Run it in your own project

Everything in this repo is parameterised. You need your own Google Cloud project and a GCS bucket for Terraform state.

1. Fork the repo.
2. In [`terraform/envs/platform/versions.tf`](terraform/envs/platform/versions.tf), point the `gcs` backend at your own bucket.
3. Set your project:

   ```bash
   cd terraform/envs/platform
   cp terraform.tfvars.example terraform.tfvars   # set project_id
   gcloud auth application-default login
   terraform init
   terraform plan
   ```

4. To use the GitHub workflows, update the Workload Identity provider and service account in [`.github/workflows`](.github/workflows), and bind the provider to your own repository.

See [`terraform/README.md`](terraform/README.md) for the full walkthrough. The Helm chart expects the image from the [portfolio](https://github.com/anadi2311/portfolio) repo's Dockerfile.

Expect real cost while GKE runs. Set `enable_gke = false` and apply when you are not using the cluster.

## Security

- No Terraform state, `terraform.tfvars` or credentials are committed; `.gitignore` excludes them.
- CI authenticates with short-lived OIDC tokens. The service account trusts only this repository.
- Application secrets live in Secret Manager and reach pods through External Secrets, not through values files.

To report a vulnerability, email [anadi.pandharkar5@gmail.com](mailto:anadi.pandharkar5@gmail.com).

## Companion lessons

- [Cloud accounts, networks, and secrets](https://anadi.space/learn/engineering/platform-cloud)
- [Helm, Git, and CI/CD](https://anadi.space/learn/engineering/helm-git-cicd)
- [CDN, DNS, and the edge](https://anadi.space/learn/engineering/cdn-edge)
- [Monitoring and observability](https://anadi.space/learn/engineering/observability)
- [Moving off GKE to Vercel](https://anadi.space/learn/engineering/move-to-vercel)

## Related repositories

| Repository | Contents |
|---|---|
| [portfolio](https://github.com/anadi2311/portfolio) | The Next.js app and all 28 lessons |
| [portfolio-data](https://github.com/anadi2311/portfolio-data) | Change data capture and analytics lab |

## License

[MIT](LICENSE)
