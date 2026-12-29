variable "name_prefix" {
  description = "Prefixo para nomear role e politica IAM."
  type        = string
}

variable "bucket_arn" {
  description = "ARN do bucket S3 permitido para a aplicacao."
  type        = string
}

variable "trusted_service" {
  description = "Servico AWS autorizado a assumir a role IAM."
  type        = string
  default     = "ec2.amazonaws.com"
}

variable "tags" {
  description = "Tags comuns aplicadas aos recursos IAM."
  type        = map(string)
  default     = {}
}
