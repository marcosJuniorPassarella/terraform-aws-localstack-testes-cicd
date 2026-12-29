mock_provider "aws" {}

variables {
  bucket_prefix             = "iac-pro-test-artifacts"
  enable_versioning         = true
  lifecycle_expiration_days = 90
  tags = {
    Environment = "test"
    ManagedBy   = "terraform"
  }
}

run "valida_bucket_privado_e_criptografado" {
  command = plan

  module {
    source = "./modules/storage"
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.block_public_acls == true
    error_message = "block_public_acls deve ser true para evitar exposicao publica."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.block_public_policy == true
    error_message = "block_public_policy deve ser true."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.ignore_public_acls == true
    error_message = "ignore_public_acls deve ser true."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.restrict_public_buckets == true
    error_message = "restrict_public_buckets deve ser true."
  }

  assert {
    condition     = aws_s3_bucket_versioning.this.versioning_configuration[0].status == "Enabled"
    error_message = "Versioning obrigatorio no S3."
  }

  assert {
    condition     = one(aws_s3_bucket_server_side_encryption_configuration.this.rule).apply_server_side_encryption_by_default[0].sse_algorithm == "AES256"
    error_message = "Criptografia padrao esperada: AES256."
  }
}

run "valida_lifecycle_retencao_minima" {
  command = plan

  module {
    source = "./modules/storage"
  }

  variables {
    lifecycle_expiration_days = 10
  }

  expect_failures = [
    var.lifecycle_expiration_days
  ]
}
