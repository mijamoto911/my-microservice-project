locals {
  is_postgres = contains(lower(var.engine), "postgres")
  is_mysql    = contains(lower(var.engine), "mysql")

  db_port = var.port != null ? var.port : (local.is_mysql ? 3306 : 5432)

  
  rds_parameter_family                 = coalesce(var.parameter_family, local.is_postgres ? "postgres16" : "mysql8.0")
  aurora_cluster_parameter_family_auto = local.is_postgres ? "aurora-postgresql16" : "aurora-mysql8.0"
  aurora_instance_parameter_family_auto= local.is_postgres ? "aurora-postgresql16" : "aurora-mysql8.0"

  aurora_cluster_parameter_family = coalesce(var.aurora_cluster_parameter_family, local.aurora_cluster_parameter_family_auto)
  aurora_instance_parameter_family= coalesce(var.aurora_instance_parameter_family, local.aurora_instance_parameter_family_auto)

  tags_common = merge(
    {
      Name        = "${var.name_prefix}-db"
      Environment = "dev"
      Module      = "rds"
    },
    var.tags
  )
}

resource "aws_db_subnet_group" "this" {
  name       = "${var.name_prefix}-db-subnets"
  subnet_ids = var.subnet_ids
  tags       = local.tags_common
}

resource "aws_security_group" "this" {
  name        = "${var.name_prefix}-db-sg"
  description = "DB access"
  vpc_id      = var.vpc_id
  tags        = local.tags_common

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Дозволи інгресу за списком CIDR
resource "aws_security_group_rule" "ingress_cidrs" {
  for_each = toset(var.allowed_cidr_blocks)

  type              = "ingress"
  from_port         = local.db_port
  to_port           = local.db_port
  protocol          = "tcp"
  cidr_blocks       = [each.value]
  security_group_id = aws_security_group.this.id
}
