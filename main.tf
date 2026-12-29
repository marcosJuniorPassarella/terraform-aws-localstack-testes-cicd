module "network" {
  source = "./modules/network"

  name_prefix    = local.name_prefix
  vpc_cidr       = var.vpc_cidr
  public_subnets = var.public_subnets
  tags           = local.common_tags
}

module "storage" {
  source = "./modules/storage"

  bucket_prefix             = local.bucket_name
  enable_versioning         = var.enable_versioning
  kms_key_arn               = var.kms_key_arn
  lifecycle_expiration_days = var.lifecycle_expiration_days
  tags                      = local.common_tags
}

module "iam" {
  source = "./modules/iam"

  name_prefix = local.name_prefix
  bucket_arn  = module.storage.bucket_arn
  tags        = local.common_tags
}
