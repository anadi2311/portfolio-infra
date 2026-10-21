# argocd/

Argo CD Application manifests for Learn installs will live here.

Expected soft-wall shape (same cluster, two Applications):

- `learn-dev` → chart `portfolio-web` + `values-dev.yaml`
- `learn-prod` → chart `portfolio-web` + `values-prod.yaml`

Not wired yet. Terraform does not create these namespaces; Argo / Helm does.
