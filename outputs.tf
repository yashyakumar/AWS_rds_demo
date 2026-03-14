output "rds_endpoint" {
  description = "Oracle RDS connection endpoint"
  value       = aws_db_instance.oracle_rds.endpoint
}

output "rds_port" {
  description = "Oracle RDS port"
  value       = aws_db_instance.oracle_rds.port
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.oracle_main_vpc.id
}

output "db_subnet_group" {
  description = "DB subnet group name"
  value       = aws_db_subnet_group.oracle_main_vpc.rds_subnet_grp.name
}