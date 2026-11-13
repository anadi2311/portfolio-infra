# Company shape: dedicated identity for CI applies (Workload Identity Federation).
# Classroom first labs may still use human ADC; CI impersonates this SA.

resource "google_service_account" "terraform_runner" {
  account_id   = var.account_id
  display_name = var.display_name
  description  = "Applies portfolio-infra. Prefer workload identity in CI; avoid long-lived JSON keys when you can."
}

resource "google_project_iam_member" "tf_runner_network_admin" {
  project = var.project_id
  role    = "roles/compute.networkAdmin"
  member  = "serviceAccount:${google_service_account.terraform_runner.email}"
}

resource "google_project_iam_member" "tf_runner_secret_admin" {
  project = var.project_id
  role    = "roles/secretmanager.admin"
  member  = "serviceAccount:${google_service_account.terraform_runner.email}"
}

resource "google_project_iam_member" "tf_runner_sa_user" {
  project = var.project_id
  role    = "roles/iam.serviceAccountUser"
  member  = "serviceAccount:${google_service_account.terraform_runner.email}"
}

# Needed so a full terraform plan can refresh project IAM bindings (classroom).
resource "google_project_iam_member" "tf_runner_project_iam_admin" {
  project = var.project_id
  role    = "roles/resourcemanager.projectIamAdmin"
  member  = "serviceAccount:${google_service_account.terraform_runner.email}"
}

# Create and manage the classroom GKE cluster from CI apply.
resource "google_project_iam_member" "tf_runner_container_admin" {
  project = var.project_id
  role    = "roles/container.admin"
  member  = "serviceAccount:${google_service_account.terraform_runner.email}"
}

# Enable container.googleapis.com from Terraform when the GKE module runs.
resource "google_project_iam_member" "tf_runner_service_usage" {
  project = var.project_id
  role    = "roles/serviceusage.serviceUsageAdmin"
  member  = "serviceAccount:${google_service_account.terraform_runner.email}"
}
