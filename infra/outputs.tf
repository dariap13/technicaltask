output "frontend_url" {
  description = "Public frontend URL."
  value       = "http://${module.frontend_alb.dns_name}"
}

output "backend_url" {
  description = "Public backend URL."
  value       = "http://${module.backend_alb.dns_name}"
}

output "ecs_cluster_name" {
  description = "Name of the ECS cluster."
  value       = aws_ecs_cluster.this.name
}

output "private_data_bucket_name" {
  description = "Name of the S3 bucket used for personal data JSON files."
  value       = module.private_data_bucket.bucket_name
}

output "database_endpoint" {
  description = "RDS endpoint."
  value       = module.rds.endpoint
}

output "database_secret_arn" {
  description = "Secrets Manager ARN containing the backend database connection string."
  value       = aws_secretsmanager_secret.backend_database_url.arn
}

output "waf_web_acl_arn" {
  description = "ARN of the WAF web ACL protecting both ALBs."
  value       = module.geo_waf.web_acl_arn
}
