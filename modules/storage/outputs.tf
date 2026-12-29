output "bucket_id" {
  description = "Nome do bucket S3 criado."
  value       = aws_s3_bucket.this.id
}

output "bucket_arn" {
  description = "ARN completo do bucket S3 criado."
  value       = aws_s3_bucket.this.arn
}

output "versioning_enabled" {
  description = "Indica se o versionamento do bucket esta ativo."
  value       = var.enable_versioning
}
