# Remote State isolado para PROD com criptografia e lock nativo (1.10+)
# terraform {
#   backend "s3" {
#     bucket       = "minha-org-tfstate-prod"
#     key          = "prod/terraform.tfstate"
#     region       = "us-east-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
