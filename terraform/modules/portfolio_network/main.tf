# Same decisions as the platform-cloud gcloud lab (custom VPC + one regional subnet).

resource "google_compute_network" "portfolio" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "portfolio" {
  name                     = var.subnet_name
  ip_cidr_range            = var.subnet_primary_cidr
  region                   = var.region
  network                  = google_compute_network.portfolio.id
  private_ip_google_access = true

  secondary_ip_range {
    range_name    = "pods"
    ip_cidr_range = var.pods_secondary_cidr
  }

  secondary_ip_range {
    range_name    = "services"
    ip_cidr_range = var.services_secondary_cidr
  }
}

resource "google_compute_subnetwork" "portfolio_tf_lab" {
  count = var.create_lab_extra_subnet ? 1 : 0

  name          = "portfolio-subnet-tf-lab"
  ip_cidr_range = var.lab_extra_subnet_cidr
  region        = var.region
  network       = google_compute_network.portfolio.id
}
