output "vpc_name" {
  value       = try(module.network[0].vpc_name, null)
  description = "Custom VPC name."
}

output "subnet_self_link" {
  value       = try(module.network[0].subnet_self_link, null)
  description = "Primary subnet self link."
}

output "classroom_secret_id" {
  value       = try(module.secrets[0].secret_id, null)
  description = "Secret Manager slot id when managed."
}

output "terraform_runner_email" {
  value       = try(module.runner[0].email, null)
  description = "CI runner service account email."
}
