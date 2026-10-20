output "email" {
  value = google_service_account.terraform_runner.email
}

output "name" {
  value = google_service_account.terraform_runner.name
}

output "account_id" {
  value = google_service_account.terraform_runner.account_id
}
