variable "bucket_prefix" {
  description = "Prefixo globalmente unico do bucket S3 (maximo 37 chars)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.bucket_prefix)) && length(var.bucket_prefix) <= 37
    error_message = "bucket_prefix deve usar [a-z0-9-] e ter no maximo 37 caracteres."
  }
}

variable "enable_versioning" {
  description = "Ativa versionamento no bucket S3."
  type        = bool
  default     = true
}

variable "kms_key_arn" {
  description = "ARN opcional de chave KMS. Quando nulo, utiliza AES256."
  type        = string
  default     = null
  sensitive   = true
}

variable "lifecycle_expiration_days" {
  description = "Dias para expiracao de versoes nao atuais no S3."
  type        = number
  default     = 90

  validation {
    condition     = var.lifecycle_expiration_days >= 30
    error_message = "lifecycle_expiration_days deve ser >= 30 dias."
  }
}

variable "tags" {
  description = "Tags comuns aplicadas ao bucket S3."
  type        = map(string)
  default     = {}
}
