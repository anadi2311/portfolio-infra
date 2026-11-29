# Slots only. Never commit Neon or Auth secret values in .tf or .tfvars.

resource "google_secret_manager_secret" "classroom_demo" {
  secret_id = var.secret_id

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret" "app_slots" {
  for_each  = toset(var.app_secret_ids)
  secret_id = each.value

  replication {
    auto {}
  }
}
