variable "project_name" {
  description = "Nome base do projeto usado para prefixar recursos e tags."
  type        = string
  default     = "iac-pro"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name deve conter apenas letras minusculas, numeros e hifens."
  }
}

variable "environment" {
  description = "Ambiente alvo da infraestrutura (dev, staging ou prod)."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment deve ser dev, staging ou prod."
  }
}

variable "aws_region" {
  description = "Regiao AWS onde os recursos serao provisionados."
  type        = string
  default     = "us-east-1"
}

variable "use_localstack" {
  description = "Ativa endpoints do LocalStack para testes gratuitos sem conta AWS."
  type        = bool
  default     = true
}

variable "localstack_endpoint" {
  description = "URL do emulador LocalStack local."
  type        = string
  default     = "http://localhost:4566"
}

variable "vpc_cidr" {
  description = "Bloco CIDR principal da VPC."
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr deve ser um bloco CIDR IPv4 valido."
  }
}

variable "public_subnets" {
  description = "Mapa de subnets publicas criadas via for_each."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "enable_versioning" {
  description = "Habilita versionamento de objetos no bucket S3."
  type        = bool
  default     = true
}

variable "lifecycle_expiration_days" {
  description = "Dias para expiracao de versoes antigas no bucket S3."
  type        = number
  default     = 90

  validation {
    condition     = var.lifecycle_expiration_days >= 30
    error_message = "lifecycle_expiration_days deve ser no minimo 30 dias."
  }
}

variable "kms_key_arn" {
  description = "ARN opcional da chave KMS para criptografar o S3 (se nulo, usa AES256)."
  type        = string
  default     = null
  sensitive   = true
}

variable "bootstrap_api_token" {
  description = "Exemplo de variavel ephemeral (Terraform 1.10+): nunca vai ao tfstate."
  type        = string
  default     = ""
  sensitive   = true
  ephemeral   = true
}
