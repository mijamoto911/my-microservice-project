variable "name_prefix" {
  description = "Префікс для імен ресурсів (наприклад, lesson-9)"
  type        = string
}

variable "use_aurora" {
  description = "true => створюємо Aurora Cluster; false => звичайний RDS instance"
  type        = bool
  default     = false
}

variable "engine" {
  description = "postgres | mysql | aurora-postgresql | aurora-mysql"
  type        = string
  default     = "postgres"
}

variable "engine_version" {
  description = "Версія движка (наприклад, 16.4 для postgres, 8.0.36 для mysql)"
  type        = string
}

variable "instance_class" {
  description = "Клас інстансу для RDS або Aurora instance (db.t3.medium, db.r6g.large, ...)"
  type        = string
  default     = "db.t3.medium"
}

variable "multi_az" {
  description = "Для звичайної RDS: вмикає Multi-AZ"
  type        = bool
  default     = false
}

variable "allocated_storage" {
  description = "Для звичайної RDS: розмір у GB"
  type        = number
  default     = 20
}

variable "storage_type" {
  description = "gp2 | gp3 | io1 (для звичайної RDS)"
  type        = string
  default     = "gp3"
}

variable "username" {
  description = "DB master username"
  type        = string
  default     = "dbadmin"
}

variable "password" {
  description = "DB master password (sensitive)"
  type        = string
  sensitive   = true
}

variable "publicly_accessible" {
  description = "Чи робити інстанс публічно доступним"
  type        = bool
  default     = false
}

variable "backup_retention_days" {
  description = "Кількість днів бекапів"
  type        = number
  default     = 7
}

variable "preferred_backup_window" {
  description = "Вікно бекапу (hh24:mi-hh24:mi, UTC)"
  type        = string
  default     = "03:00-04:00"
}

variable "preferred_maintenance_window" {
  description = "Вікно обслуговування (ddd:hh24:mi-ddd:hh24:mi, UTC)"
  type        = string
  default     = "sun:05:00-sun:06:00"
}

variable "skip_final_snapshot" {
  description = "Пропустити фінальний snapshot при видаленні"
  type        = bool
  default     = true
}

variable "vpc_id" {
  description = "ID VPC, у якій створюється SG"
  type        = string
}

variable "subnet_ids" {
  description = "Список приватних subnet IDs для Subnet Group"
  type        = list(string)
}

variable "allowed_cidr_blocks" {
  description = "Яким CIDR дозволено підключення до БД"
  type        = list(string)
  default     = []
}

variable "port" {
  description = "Порт БД (якщо null — визначається автоматично)"
  type        = number
  default     = null
}


variable "parameter_family" {
  description = "Сімейство для aws_db_parameter_group (наприклад postgres16 або mysql8.0)"
  type        = string
  default     = null
}

variable "aurora_cluster_parameter_family" {
  description = "Сімейство для aws_rds_cluster_parameter_group (наприклад aurora-postgresql16)"
  type        = string
  default     = null
}

variable "aurora_instance_parameter_family" {
  description = "Сімейство для aws_db_parameter_group інстансів Aurora (наприклад aurora-postgresql16)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Додаткові теги"
  type        = map(string)
  default     = {}
}
