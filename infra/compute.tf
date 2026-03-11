resource "aws_ecs_cluster" "this" {
  name = "${local.name_prefix}-ecs"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-ecs"
    },
  )
}

module "frontend_alb" {
  source = "./modules/alb"

  name              = "${local.name_prefix}-front"
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  security_group_id = aws_security_group.frontend_alb.id
  target_port       = var.frontend_container_port
  health_check_path = var.frontend_health_check_path
  tags              = local.common_tags
}

module "backend_alb" {
  source = "./modules/alb"

  name              = "${local.name_prefix}-back"
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  security_group_id = aws_security_group.backend_alb.id
  target_port       = var.backend_container_port
  health_check_path = var.backend_health_check_path
  tags              = local.common_tags
}

module "geo_waf" {
  source = "./modules/waf_geo"

  name_prefix           = local.name_prefix
  alb_arns              = [module.frontend_alb.arn, module.backend_alb.arn]
  allowed_country_codes = var.allowed_country_codes
  tags                  = local.common_tags
}

module "frontend_service" {
  source = "./modules/ecs_service"

  name                              = "${local.name_prefix}-frontend"
  cluster_arn                       = aws_ecs_cluster.this.arn
  cluster_name                      = aws_ecs_cluster.this.name
  subnet_ids                        = module.network.private_app_subnet_ids
  security_group_ids                = [aws_security_group.frontend_service.id]
  container_port                    = var.frontend_container_port
  desired_count                     = var.frontend_desired_count
  cpu                               = var.frontend_cpu
  memory                            = var.frontend_memory
  image                             = local.frontend_image
  target_group_arn                  = module.frontend_alb.target_group_arn
  aws_region                        = var.aws_region
  environment                       = local.frontend_environment
  log_retention_in_days             = var.log_retention_in_days
  health_check_grace_period_seconds = 30
  tags                              = local.common_tags
}

module "backend_service" {
  source = "./modules/ecs_service"

  name                              = "${local.name_prefix}-backend"
  cluster_arn                       = aws_ecs_cluster.this.arn
  cluster_name                      = aws_ecs_cluster.this.name
  subnet_ids                        = module.network.private_app_subnet_ids
  security_group_ids                = [aws_security_group.backend_service.id]
  container_port                    = var.backend_container_port
  desired_count                     = var.backend_desired_count
  cpu                               = var.backend_cpu
  memory                            = var.backend_memory
  image                             = local.backend_image
  target_group_arn                  = module.backend_alb.target_group_arn
  aws_region                        = var.aws_region
  environment                       = local.backend_environment
  secrets = {
    DATABASE_URL = "${aws_secretsmanager_secret.backend_database_url.arn}:url::"
    DB_HOST      = "${aws_secretsmanager_secret.backend_database_url.arn}:host::"
    DB_PASSWORD  = "${aws_secretsmanager_secret.backend_database_url.arn}:password::"
    DB_USERNAME  = "${aws_secretsmanager_secret.backend_database_url.arn}:username::"
  }
  task_policy_json                  = data.aws_iam_policy_document.backend_task_s3_access.json
  autoscaling_enabled               = true
  autoscaling_min_capacity          = var.backend_min_capacity
  autoscaling_max_capacity          = var.backend_max_capacity
  autoscaling_cpu_target            = var.backend_cpu_target
  autoscaling_memory_target         = var.backend_memory_target
  log_retention_in_days             = var.log_retention_in_days
  health_check_grace_period_seconds = 60
  tags                              = local.common_tags
}
