module "private_data_bucket" {
  source = "./modules/s3_private_data"

  name_prefix = local.name_prefix
  tags        = local.common_tags
}

module "rds" {
  source = "./modules/rds"

  name_prefix             = local.name_prefix
  subnet_ids              = module.network.private_db_subnet_ids
  security_group_ids      = [aws_security_group.rds.id]
  db_name                 = var.db_name
  username                = var.db_username
  port                    = var.db_port
  instance_class          = var.db_instance_class
  allocated_storage       = var.db_allocated_storage
  max_allocated_storage   = var.db_max_allocated_storage
  backup_retention_period = var.db_backup_retention_period
  multi_az                = var.db_multi_az
  engine_version          = var.db_engine_version
  skip_final_snapshot     = var.db_skip_final_snapshot
  tags                    = local.common_tags
}

resource "aws_secretsmanager_secret" "backend_database_url" {
  name                    = "${local.name_prefix}/backend/database-url"
  recovery_window_in_days = 7

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-backend-database-url"
    },
  )
}

resource "aws_secretsmanager_secret_version" "backend_database_url" {
  secret_id     = aws_secretsmanager_secret.backend_database_url.id
  secret_string = jsonencode(local.backend_db_secret)
}
