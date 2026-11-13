variable "project_id" {
  type        = string
  description = "GCP project id that owns the cluster."
}

variable "cluster_name" {
  type        = string
  description = "GKE cluster name (matches gcloud lab portfolio-lab)."
  default     = "portfolio-lab"
}

variable "location" {
  type        = string
  description = "Zone for a zonal classroom cluster (for example us-central1-a)."
  default     = "us-central1-a"
}

variable "network" {
  type        = string
  description = "VPC name or self link."
}

variable "subnetwork" {
  type        = string
  description = "Subnet name or self link (must have pods/services secondaries)."
}

variable "pods_range_name" {
  type        = string
  description = "Secondary range name for Pod IPs."
  default     = "pods"
}

variable "services_range_name" {
  type        = string
  description = "Secondary range name for Service ClusterIPs."
  default     = "services"
}

variable "machine_type" {
  type        = string
  description = "Node machine type."
  default     = "e2-medium"
}

variable "node_count" {
  type        = number
  description = "Nodes in the default pool."
  default     = 1
}
