output "vpc_name" {
  value = google_compute_network.portfolio.name
}

output "vpc_id" {
  value = google_compute_network.portfolio.id
}

output "subnet_self_link" {
  value = google_compute_subnetwork.portfolio.self_link
}
