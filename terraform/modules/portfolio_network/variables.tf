variable "vpc_name" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "region" {
  type = string
}

variable "subnet_primary_cidr" {
  type = string
}

variable "pods_secondary_cidr" {
  type = string
}

variable "services_secondary_cidr" {
  type = string
}

variable "create_lab_extra_subnet" {
  type    = bool
  default = false
}

variable "lab_extra_subnet_cidr" {
  type    = string
  default = "10.0.16.0/20"
}
