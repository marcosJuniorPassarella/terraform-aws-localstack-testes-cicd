output "role_arn" {
  description = "ARN da role IAM da aplicacao."
  value       = aws_iam_role.app.arn
}

output "role_name" {
  description = "Nome da role IAM da aplicacao."
  value       = aws_iam_role.app.name
}

output "policy_arn" {
  description = "ARN da politica de menor privilegio anexada."
  value       = aws_iam_policy.s3_access.arn
}
