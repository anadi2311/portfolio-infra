# Prod root uses the same modules as dev with a separate GCS state prefix.
# Classroom default: all modules off so we do not duplicate the shared-project VPC.
# Companies usually point project_id at a different GCP project, then enable modules.

module "network" {
  source = "../../modules/portfolio_network"
  count  = var.enable_network ? 1 : 0

  vpc_name                = var.vpc_name
  subnet_name             = var.subnet_name
  region                  = var.region
  subnet_primary_cidr     = var.subnet_primary_cidr
  pods_secondary_cidr     = var.pods_secondary_cidr
  services_secondary_cidr = var.services_secondary_cidr
  create_lab_extra_subnet = var.create_lab_extra_subnet
  lab_extra_subnet_cidr   = var.lab_extra_subnet_cidr
}

module "secrets" {
  source = "../../modules/portfolio_secrets"
  count  = var.manage_classroom_secret ? 1 : 0

  secret_id = var.classroom_secret_id
}

module "runner" {
  source = "../../modules/portfolio_runner"
  count  = var.create_terraform_runner_sa ? 1 : 0

  project_id = var.project_id
}
