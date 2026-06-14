output "vpc_id" {
  value       = aws_vpc.t3_arch.id
  description = "ID of the VPC created for the three-tier architecture"
}

output "public_subnet_ids" {
  value       = aws_subnet.public_alb_subnet[*].id
  description = "IDs of the public subnets created for the three-tier architecture"
}

output "web_tier_public_subnet_ids" {
  value       = aws_subnet.web_tier_public[*].id
  description = "IDs of the public subnets hosting the web tier in the three-tier architecture"
}

output "private_db_subnet_id" {
  value       = aws_subnet.db_private[*].id
  description = "IDs of the private subnets hosting databases in the three-tier architecture"
}

output "private_backend_subnet_id" {
  value       = aws_subnet.private_app[*].id
  description = "IDs of the private subnets hosting backend services in the three-tier architecture"
}

output "nat_gateway_id" {
  value       = aws_nat_gateway.t3_nat[*].id
  description = "IDs of the NAT gateways created for the three-tier architecture"
}

output "backend_subnet_ids" {
  value = aws_subnet.private_app[*].id
}



