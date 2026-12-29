mock_provider "aws" {}

variables {
  name_prefix = "iac-pro-test"
  vpc_cidr    = "10.40.0.0/16"
  public_subnets = {
    a = {
      cidr_block        = "10.40.1.0/24"
      availability_zone = "us-east-1a"
    }
    b = {
      cidr_block        = "10.40.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
  tags = {
    Environment = "test"
    ManagedBy   = "terraform"
  }
}

run "valida_vpc_e_subnets_for_each" {
  command = plan

  module {
    source = "./modules/network"
  }

  assert {
    condition     = aws_vpc.this.cidr_block == "10.40.0.0/16"
    error_message = "CIDR da VPC deve corresponder ao parametro informado."
  }

  assert {
    condition     = aws_vpc.this.enable_dns_hostnames == true
    error_message = "DNS hostnames deve estar habilitado na VPC."
  }

  assert {
    condition     = length(aws_subnet.public) == 2
    error_message = "Devem ser criadas exatamente 2 subnets publicas via for_each."
  }
}

run "rejeita_cidr_invalido" {
  command = plan

  module {
    source = "./modules/network"
  }

  variables {
    vpc_cidr = "cidr-invalido"
  }

  expect_failures = [
    var.vpc_cidr
  ]
}
