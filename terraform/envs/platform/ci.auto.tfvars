# Non-secret classroom knobs for the shared platform root. Local terraform.tfvars can override.
project_id = "project-e829cadf-c283-4627-9fd"
region     = "us-central1"

enable_network             = true
create_lab_extra_subnet    = false
manage_classroom_secret    = true
create_terraform_runner_sa = true
# Keep false while writing Helm/CDN lessons; flip true + apply when the cluster lab resumes.
enable_gke = false
