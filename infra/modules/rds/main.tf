locals {
  db_identifier = substr("${var.name_prefix}-db", 0, 63)
}

resource "random_password" "this" {
  length  = 32
  special = false
}

resource "aws_db_subnet_group" "this" {
  name       = "${var.name_prefix}-db-subnets"
  subnet_ids = var.subnet_ids

  tags = merge(
    var.tags,
    {
      Name = "${var.name_prefix}-db-subnets"
    },
  )
}

resource "aws_db_instance" "this" {
  identifier                 = local.db_identifier
  engine                     = "postgres"
  engine_version             = var.engine_version
  instance_class             = var.instance_class
  allocated_storage          = var.allocated_storage
  max_allocated_storage      = var.max_allocated_storage
  db_name                    = var.db_name
  username                   = var.username
  password                   = random_password.this.result
  port                       = var.port
  db_subnet_group_name       = aws_db_subnet_group.this.name
  vpc_security_group_ids     = var.security_group_ids
  backup_retention_period    = var.backup_retention_period
  multi_az                   = var.multi_az
  storage_encrypted          = true
  publicly_accessible        = false
  deletion_protection        = var.deletion_protection
  skip_final_snapshot        = var.skip_final_snapshot
  apply_immediately          = var.apply_immediately
  auto_minor_version_upgrade = true

  tags = merge(
    var.tags,
    {
      Name = local.db_identifier
    },
  )
}
