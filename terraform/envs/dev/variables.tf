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
