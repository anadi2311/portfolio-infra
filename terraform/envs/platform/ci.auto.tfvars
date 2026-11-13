# Non-secret classroom knobs for the shared platform root. Local terraform.tfvars can override.
project_id = "project-e829cadf-c283-4627-9fd"
region     = "us-central1"

enable_network             = true
create_lab_extra_subnet    = false
manage_classroom_secret    = true
create_terraform_runner_sa = true
# Creates zonal portfolio-lab (one e2-medium). Delete when the lab sleeps.
enable_gke = true
