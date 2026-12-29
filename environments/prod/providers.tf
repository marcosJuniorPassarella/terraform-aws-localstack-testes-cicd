provider "aws" {
  region = "us-east-1"

  # Em producao real, credenciais vem via OIDC no GitHub Actions (sem chaves fixas).
  default_tags {
    tags = {
      Project     = "iac-pro"
      Environment = "prod"
      ManagedBy   = "terraform"
    }
  }
}
