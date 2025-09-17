output "security_group_id" {
  value       = aws_security_group.this.id
  description = "SG ID для доступу до БД"
}

output "subnet_group_name" {
  value       = aws_db_subnet_group.this.name
  description = "DB Subnet Group name"
}

# Для звичайної RDS
output "rds_address" {
  value       = try(aws_db_instance.this[0].address, null)
  description = "Endpoint звичайної RDS"
}

output "rds_port" {
  value       = try(aws_db_instance.this[0].port, null)
  description = "Порт звичайної RDS"
}

# Для Aurora
output "aurora_endpoint" {
  value       = try(aws_rds_cluster.this[0].endpoint, null)
  description = "Writer endpoint Aurora Cluster"
}

output "aurora_reader_endpoint" {
  value       = try(aws_rds_cluster.this[0].reader_endpoint, null)
  description = "Reader endpoint Aurora Cluster"
}

output "engine" {
  value       = var.engine
  description = "Використаний движок"
}
