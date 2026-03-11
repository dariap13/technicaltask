output "service_name" {
  description = "Name of the ECS service."
  value       = aws_ecs_service.this.name
}

output "task_role_arn" {
  description = "IAM role ARN assumed by the task containers."
  value       = aws_iam_role.task.arn
}
