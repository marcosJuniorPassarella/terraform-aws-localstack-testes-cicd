# terraform-aws-iac-pro

Repositório prático oficial do curso **`Terraform na Prática: AWS, LocalStack, Testes, CI/CD e IaC`**.

> **Aviso de Independência:** Este é um curso educacional independente, **sem afiliação, patrocínio ou endosso oficial da HashiCorp, IBM ou Amazon Web Services (AWS)**. Todas as marcas pertencem aos seus respectivos proprietários.

## O que este projeto entrega

- **Terraform 1.10+ (`versions.tf`)** com exemplos de `validation`, `sensitive`, `ephemeral`, `for_each` e `dynamic`.
- **Suporte opcional ao LocalStack gratuito** (`docker-compose.yml` + `use_localstack = true`) para praticar sem cartão AWS.
- **3 módulos reutilizáveis:**
  - `modules/network/` — VPC, subnets públicas via `for_each`, Internet Gateway e route table.
  - `modules/storage/` — bucket S3 privado com `public_access_block`, versioning, criptografia e lifecycle.
  - `modules/iam/` — role e policy `aws_iam_policy_document` seguindo *least privilege*.
- **Isolamento de ambientes:** `environments/dev/` e `environments/prod/` com exemplos de **Remote State S3 + `use_lockfile = true`** (sem tabela DynamoDB obrigatória).
- **Testes nativos offline (`tests/*.tftest.hcl`)** com `mock_provider "aws" {}` e `command = plan`.
- **Qualidade e segurança:** `.github/workflows/terraform.yml` (fmt, validate, test, TFLint, Checkov e exemplo comentado de OIDC).

## Como executar localmente

```bash
# 1. Formatação, inicialização sem backend e validação
terraform fmt -check -recursive
terraform init -backend=false
terraform validate

# 2. Testes unitários offline (sem credenciais AWS)
terraform test

# 3. (Opcional) Subir LocalStack gratuito via Docker
docker compose up -d
cp terraform.tfvars.example terraform.tfvars
terraform plan
```

## Estrutura de pastas

```text
terraform-aws-iac-pro/
├── versions.tf
├── providers.tf
├── backend.tf
├── variables.tf
├── locals.tf
├── main.tf
├── outputs.tf
├── terraform.tfvars.example
├── docker-compose.yml
├── .checkov.yaml
├── .tflint.hcl
├── .gitignore
├── .github/workflows/terraform.yml
├── modules/
│   ├── network/
│   ├── storage/
│   └── iam/
├── environments/
│   ├── dev/
│   └── prod/
└── tests/
    ├── network.tftest.hcl
    └── storage.tftest.hcl
```
