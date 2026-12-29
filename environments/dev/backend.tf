# Remote State isolado para DEV (descomente quando houver bucket S3 real)
# terraform {
#   backend "s3" {
#     bucket       = "minha-org-tfstate-dev"
#     key          = "dev/terraform.tfstate"
#     region       = "us-east-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
