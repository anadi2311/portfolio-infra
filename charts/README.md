# charts/

Helm charts for **app installs** on the shared classroom cluster (soft wall).

Terraform under `terraform/envs/platform` owns the VPC, runner SA, and Secret Manager *slots*. This folder will own how Learn runs more than once:

| Install | Intended namespace | Hostname (later) |
|---|---|---|
| Practice | `learn-dev` | nip.io / `dev.` hostname |
| Readers | `learn-prod` | apex or prod hostname |

Promote path (build image → deploy to `learn-dev` → accept → deploy same tag to `learn-prod`) is taught in the Helm / CI lesson. Placeholders here keep the repo shape honest before those charts ship.

```text
charts/
  portfolio-web/     # thin stub until helm-git-cicd fills templates
```
