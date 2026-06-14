
output "rds_endpoint" {
  value = aws_db_instance.t3_arch_db_instance.endpoint
}

output "rds_identifier" {
  value = aws_db_instance.t3_arch_db_instance.identifier
}

output "rds_arn" {
  value = aws_db_instance.t3_arch_db_instance.arn
}

output "rds_address" {
  value = aws_db_instance.t3_arch_db_instance.address
}
