locals {
  environment = "prod"
  name_prefix = "iac-pro-${local.environment}"
  tags = {
    Project     = "iac-pro"
    Environment = local.environment
    ManagedBy   = "terraform"
    Criticality = "high"
  }
}

module "network" {
  source = "../../modules/network"

  name_prefix = local.name_prefix
  vpc_cidr    = "10.30.0.0/16"
  public_subnets = {
    a = {
      cidr_block        = "10.30.1.0/24"
      availability_zone = "us-east-1a"
    }
    b = {
      cidr_block        = "10.30.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
  tags = local.tags
}

module "storage" {
  source = "../../modules/storage"

  bucket_prefix             = "${local.name_prefix}-artifacts"
  enable_versioning         = true
  lifecycle_expiration_days = 180
  tags                      = local.tags
}

module "iam" {
  source = "../../modules/iam"

  name_prefix = local.name_prefix
  bucket_arn  = module.storage.bucket_arn
  tags        = local.tags
}
