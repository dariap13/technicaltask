locals {
  name_prefix = "${var.project}-${var.environment}"
  azs         = slice(data.aws_availability_zones.available.names, 0, var.availability_zone_count)

  common_tags = merge(
    {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "Terraform"
      Stack       = "infra"
    },
    var.tags,
  )

  frontend_image = "${var.frontend_ecr_repository_url}:${var.image_tag}"
  backend_image  = "${var.backend_ecr_repository_url}:${var.image_tag}"

  backend_db_secret = {
    username = module.rds.username
    password = module.rds.password
    host     = module.rds.address
    port     = module.rds.port
    dbname   = module.rds.db_name
    url      = "postgresql://${module.rds.username}:${module.rds.password}@${module.rds.address}:${module.rds.port}/${module.rds.db_name}"
  }

  frontend_environment = merge(
    {
      APP_ENV = var.environment
    },
    var.frontend_environment,
  )

  backend_environment = merge(
    {
      APP_ENV          = var.environment
      AWS_REGION       = var.aws_region
      S3_BUCKET_NAME   = module.private_data_bucket.bucket_name
      S3_BUCKET_REGION = var.aws_region
      S3_JSON_PREFIX   = var.personal_data_prefix
    },
    var.backend_environment,
  )
}
