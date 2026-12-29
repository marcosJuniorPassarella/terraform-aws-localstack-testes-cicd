variable "name_prefix" {
  description = "Prefixo padrao para nomear recursos de rede."
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR IPv4 principal da VPC."
  type        = string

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
}

variable "tags" {
  description = "Mapa de tags comuns aplicadas aos recursos."
  type        = map(string)
  default     = {}
}
