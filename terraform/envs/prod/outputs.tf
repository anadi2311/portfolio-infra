output "vpc_name" {
  value       = try(module.network[0].vpc_name, null)
  description = "Custom VPC name when enable_network is true."
}

output "terraform_runner_email" {
  value       = try(module.runner[0].email, null)
  description = "Runner SA email when managed in this env."
}
