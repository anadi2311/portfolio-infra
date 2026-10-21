terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  # Prefix kept as …/dev so existing remote state keeps working after the
  # folder rename envs/dev → envs/platform. One notebook for the shared platform.
  backend "gcs" {
    bucket = "portfolio-tfstate-e829cadf"
    prefix = "terraform/portfolio/dev"
  }
}
