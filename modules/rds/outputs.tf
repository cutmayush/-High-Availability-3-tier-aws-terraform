output "db_subnet_group_name" {
  description = "Name of the RDS database subnet group"
  value       = aws_db_subnet_group.main.name
}

output "db_endpoint" {
  description = "RDS MySQL connection endpoint"
  value       = aws_db_instance.mysql.endpoint
}

output "db_address" {
  description = "RDS MySQL hostname"
  value       = aws_db_instance.mysql.address
}

output "db_port" {
  description = "RDS MySQL port"
  value       = aws_db_instance.mysql.port
}

output "db_name" {
  description = "Initial database name"
  value       = aws_db_instance.mysql.db_name
}