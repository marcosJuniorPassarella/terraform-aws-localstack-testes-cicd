output "vpc_id" {
  description = "ID da VPC provisionada pelo modulo network."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Mapa de IDs das subnets publicas criadas com for_each."
  value       = module.network.public_subnet_ids
}

output "bucket_id" {
  description = "Nome do bucket S3 privado criado pelo modulo storage."
  value       = module.storage.bucket_id
}

output "bucket_arn" {
  description = "ARN do bucket S3 privado."
  value       = module.storage.bucket_arn
}

output "app_role_arn" {
  description = "ARN da role IAM com politica de menor privilegio."
  value       = module.iam.role_arn
}
