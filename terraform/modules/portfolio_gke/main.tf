# Same classroom choices as platform-cloud gcloud Stage 10, plus GKE Workload Identity
# so External Secrets Operator can read Google Secret Manager with zero JSON keys.

resource "google_project_service" "container" {
  project            = var.project_id
  service            = "container.googleapis.com"
  disable_on_destroy = false
}

resource "google_container_cluster" "lab" {
  name     = var.cluster_name
  project  = var.project_id
  location = var.location

  network    = var.network
  subnetwork = var.subnetwork

  networking_mode = "VPC_NATIVE"
  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_range_name
    services_secondary_range_name = var.services_range_name
  }

  # Enable GKE Workload Identity so Kubernetes service accounts can impersonate
  # least-privilege Google service accounts (used by External Secrets Operator).
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  # Single default pool keeps the lab close to the gcloud one-liner.
  initial_node_count = var.node_count
  node_config {
    machine_type = var.machine_type
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
    workload_metadata_config {
      mode = "GKE_METADATA"
    }
  }

  # Lab must be deletable when credits sleep.
  deletion_protection = false

  depends_on = [google_project_service.container]
}
