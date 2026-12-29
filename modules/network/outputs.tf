output "vpc_id" {
  description = "ID da VPC criada."
  value       = aws_vpc.this.id
}

output "internet_gateway_id" {
  description = "ID do Internet Gateway anexado a VPC."
  value       = aws_internet_gateway.this.id
}

output "public_subnet_ids" {
  description = "Mapa de chave para ID das subnets publicas."
  value       = { for key, subnet in aws_subnet.public : key => subnet.id }
}
