output "cluster_name" {
  value       = google_container_cluster.lab.name
  description = "GKE cluster name."
}

output "location" {
  value       = google_container_cluster.lab.location
  description = "Cluster location (zone)."
}

output "endpoint" {
  value       = google_container_cluster.lab.endpoint
  description = "Control-plane endpoint."
  sensitive   = true
}
