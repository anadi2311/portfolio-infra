variable "secret_id" {
  type = string
}

variable "app_secret_ids" {
  type        = list(string)
  description = "Empty Secret Manager slots for dev and prod app runtime secrets."
  default = [
    "portfolio-dev-database-url",
    "portfolio-dev-auth-secret",
    "portfolio-prod-database-url",
    "portfolio-prod-auth-secret",
  ]
}
