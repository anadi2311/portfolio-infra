# charts/

Helm charts for **app installs** on the shared classroom GKE cluster (soft wall).

Terraform under `terraform/envs/platform` owns the VPC, runner SA, Secret Manager slots, and GKE cluster. `charts/portfolio-web/` owns deploying the Next.js app into `learn-dev` and `learn-prod`:

| Environment | Namespace | Values file | Secret Manager keys |
|---|---|---|---|
| Practice | `learn-dev` | `values-dev.yaml` | `portfolio-dev-*` |
| Production | `learn-prod` | `values-prod.yaml` | `portfolio-prod-*` |

Validate and render locally before deploying:

```bash
helm lint charts/portfolio-web -f charts/portfolio-web/values-dev.yaml --set image.tag=deadbeef
helm template portfolio-web charts/portfolio-web -f charts/portfolio-web/values-dev.yaml --set image.tag=deadbeef
```
