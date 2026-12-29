# Exemplo de Remote State no Amazon S3 com lock nativo (Terraform 1.10+).
# Sem necessidade de tabela DynamoDB quando use_lockfile = true.
#
# Para ativar em producao:
# 1. Crie o bucket S3 de state com versioning e criptografia habilitados.
# 2. Descomente o bloco abaixo e ajuste bucket/key/region.
# 3. Execute: terraform init -migrate-state
#
# terraform {
#   backend "s3" {
#     bucket       = "minha-org-tfstate-prod"
#     key          = "terraform-aws-iac-pro/terraform.tfstate"
#     region       = "us-east-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
