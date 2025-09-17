resource "aws_db_parameter_group" "rds" {
  count       = var.use_aurora ? 0 : 1
  name        = "${var.name_prefix}-rds-pg"
  family      = local.rds_parameter_family
  description = "RDS parameter group"
  tags        = local.tags_common

  
  parameter {
    name  = local.is_postgres ? "log_statement" : "general_log"
    value = local.is_postgres ? "none" : "0"
  }

  parameter {
    name  = local.is_postgres ? "max_connections" : "max_connections"
    value = local.is_postgres ? "200" : "150"
  }
}

resource "aws_db_instance" "this" {
  count                       = var.use_aurora ? 0 : 1
  identifier                  = "${var.name_prefix}-rds"
  engine                      = var.engine
  engine_version              = var.engine_version

  instance_class              = var.instance_class
  allocated_storage           = var.allocated_storage
  storage_type                = var.storage_type
  storage_encrypted           = true

  username                    = var.username
  password                    = var.password

  port                        = local.db_port
  db_subnet_group_name        = aws_db_subnet_group.this.name
  vpc_security_group_ids      = [aws_security_group.this.id]
  parameter_group_name        = aws_db_parameter_group.rds[0].name

  multi_az                    = var.multi_az
  publicly_accessible         = var.publicly_accessible

  backup_retention_period     = var.backup_retention_days
  preferred_backup_window     = var.preferred_backup_window
  maintenance_window          = var.preferred_maintenance_window

  apply_immediately           = true
  skip_final_snapshot         = var.skip_final_snapshot

  deletion_protection         = false

  tags                        = local.tags_common

  depends_on = [aws_db_parameter_group.rds]
}
