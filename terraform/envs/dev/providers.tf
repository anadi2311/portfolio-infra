provider "google" {
  project = var.project_id
  region  = var.region
  # Auth: ADC locally, or GitHub Actions via Workload Identity Federation
  # impersonating portfolio-tf-runner (see .github/workflows).
}
