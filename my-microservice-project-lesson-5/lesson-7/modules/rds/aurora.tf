resource "aws_rds_cluster_parameter_group" "aurora_cluster" {
  count       = var.use_aurora ? 1 : 0
  name        = "${var.name_prefix}-aurora-cluster-pg"
  family      = local.aurora_cluster_parameter_family
  description = "Aurora cluster parameter group"
  tags        = local.tags_common

  # Приклади (для postgres — log_statement; для mysql – general_log на рівні інстансу зазвичай)
  parameter {
    name  = local.is_postgres ? "log_statement" : "binlog_format"
    value = local.is_postgres ? "none" : "ROW"
  }
}

resource "aws_db_parameter_group" "aurora_instance" {
  count       = var.use_aurora ? 1 : 0
  name        = "${var.name_prefix}-aurora-inst-pg"
  family      = local.aurora_instance_parameter_family
  description = "Aurora instance parameter group"
  tags        = local.tags_common

  parameter {
    name  = "max_connections"
    value = local.is_postgres ? "200" : "150"
  }
}

# Кластер
resource "aws_rds_cluster" "this" {
  count                      = var.use_aurora ? 1 : 0

  cluster_identifier         = "${var.name_prefix}-aurora"
  engine                     = var.engine                         # aurora-postgresql | aurora-mysql
  engine_version             = var.engine_version

  master_username            = var.username
  master_password            = var.password

  port                       = local.db_port
  db_subnet_group_name       = aws_db_subnet_group.this.name
  vpc_security_group_ids     = [aws_security_group.this.id]
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.aurora_cluster[0].name

  backup_retention_period    = var.backup_retention_days
  preferred_backup_window    = var.preferred_backup_window
  preferred_maintenance_window = var.preferred_maintenance_window

  storage_encrypted          = true
  deletion_protection        = false
  skip_final_snapshot        = var.skip_final_snapshot

  # For public access (зазвичай false)
  apply_immediately          = true

  tags                       = local.tags_common
}

# Writer інстанс (мінімальний 1)
resource "aws_rds_cluster_instance" "writer" {
  count                        = var.use_aurora ? 1 : 0

  identifier                   = "${var.name_prefix}-aurora-writer-1"
  cluster_identifier           = aws_rds_cluster.this[0].id
  instance_class               = var.instance_class
  engine                       = var.engine
  engine_version               = var.engine_version
  publicly_accessible          = var.publicly_accessible

  db_parameter_group_name      = aws_db_parameter_group.aurora_instance[0].name
  db_subnet_group_name         = aws_db_subnet_group.this.name

  apply_immediately            = true
  tags                         = local.tags_common
}
