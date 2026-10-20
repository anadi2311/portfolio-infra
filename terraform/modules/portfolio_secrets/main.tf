# Slot only. Never commit the Neon (or other) secret value in .tf or .tfvars.

resource "google_secret_manager_secret" "classroom_demo" {
  secret_id = var.secret_id

  replication {
    auto {}
  }
}
