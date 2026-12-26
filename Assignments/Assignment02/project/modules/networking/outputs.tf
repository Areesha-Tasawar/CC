output "vpc_id" {
  description = "VPC ID"
  value       = var.vpc_id
}

output "subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public_subnet.id
}

output "igw_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.igw.id
}

output "route_table_id" {
  description = "Default route table ID"
  value       = aws_default_route_table.default.id
}