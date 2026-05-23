output "oidc_provider_arn" {
  description = "ARN of the GitHub OIDC provider"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "role_arn" {
  description = "ARN of the GitHub Actions Terraform role"
  value       = aws_iam_role.github_actions_terraform.arn
}

output "role_name" {
  description = "Name of the GitHub Actions Terraform role"
  value       = aws_iam_role.github_actions_terraform.name
}
