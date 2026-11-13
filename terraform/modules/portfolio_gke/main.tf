# Same classroom choices as platform-cloud gcloud Stage 10:
# Standard, zonal, one e2-medium node, VPC-native on portfolio-subnet, public control plane.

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

  # Single default pool keeps the lab close to the gcloud one-liner.
  initial_node_count = var.node_count
  node_config {
    machine_type = var.machine_type
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }

  # Lab must be deletable when credits sleep.
  deletion_protection = false

  depends_on = [google_project_service.container]
}
