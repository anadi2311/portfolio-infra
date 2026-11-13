variable "project_id" {
  type        = string
  description = "GCP project id (not the display name)."
}

variable "region" {
  type        = string
  description = "Primary region for regional resources."
  default     = "us-central1"
}

variable "enable_network" {
  type        = bool
  description = "Manage the classroom VPC and subnet."
  default     = true
}

variable "vpc_name" {
  type    = string
  default = "portfolio-vpc"
}

variable "subnet_name" {
  type    = string
  default = "portfolio-subnet"
}

variable "subnet_primary_cidr" {
  type    = string
  default = "10.0.0.0/20"
}

variable "pods_secondary_cidr" {
  type    = string
  default = "10.4.0.0/14"
}

variable "services_secondary_cidr" {
  type    = string
  default = "10.8.0.0/20"
}

variable "create_lab_extra_subnet" {
  type    = bool
  default = false
}

variable "lab_extra_subnet_cidr" {
  type    = string
  default = "10.0.16.0/20"
}

variable "manage_classroom_secret" {
  type    = bool
  default = true
}

variable "classroom_secret_id" {
  type    = string
  default = "portfolio-classroom-demo"
}

variable "create_terraform_runner_sa" {
  type        = bool
  description = "Manage the CI runner service account and its project roles."
  default     = true
}

variable "enable_gke" {
  type        = bool
  description = "Manage the classroom GKE cluster (portfolio-lab). Keep false until you accept node charges."
  default     = false
}

variable "gke_location" {
  type        = string
  description = "Zone for the zonal classroom cluster."
  default     = "us-central1-a"
}

variable "gke_cluster_name" {
  type        = string
  description = "GKE cluster name."
  default     = "portfolio-lab"
}
