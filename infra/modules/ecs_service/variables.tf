variable "name" {
  description = "Service name used for ECS resources."
  type        = string
}

variable "cluster_arn" {
  description = "ARN of the ECS cluster."
  type        = string
}

variable "cluster_name" {
  description = "Name of the ECS cluster."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs where the ECS service should run."
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs attached to ECS tasks."
  type        = list(string)
}

variable "container_port" {
  description = "Port exposed by the container."
  type        = number
}

variable "desired_count" {
  description = "Desired number of tasks."
  type        = number
}

variable "cpu" {
  description = "CPU units for the ECS task."
  type        = number
}

variable "memory" {
  description = "Memory in MiB for the ECS task."
  type        = number
}

variable "image" {
  description = "Container image URI."
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN."
  type        = string
}

variable "aws_region" {
  description = "AWS region for logging."
  type        = string
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention."
  type        = number
  default     = 30
}

variable "environment" {
  description = "Plain-text environment variables passed to the container."
  type        = map(string)
  default     = {}
}

variable "secrets" {
  description = "Secrets injected into the container as environment variables."
  type        = map(string)
  default     = {}
}

variable "task_policy_json" {
  description = "Optional inline IAM policy JSON attached to the task role."
  type        = string
  default     = null
}

variable "assign_public_ip" {
  description = "Whether ECS tasks should receive public IP addresses."
  type        = bool
  default     = false
}

variable "autoscaling_enabled" {
  description = "Whether ECS service auto scaling should be enabled."
  type        = bool
  default     = false
}

variable "autoscaling_min_capacity" {
  description = "Minimum capacity for ECS auto scaling."
  type        = number
  default     = 1
}

variable "autoscaling_max_capacity" {
  description = "Maximum capacity for ECS auto scaling."
  type        = number
  default     = 4
}

variable "autoscaling_cpu_target" {
  description = "Target CPU utilization for ECS auto scaling."
  type        = number
  default     = 60
}

variable "autoscaling_memory_target" {
  description = "Target memory utilization for ECS auto scaling."
  type        = number
  default     = 75
}

variable "health_check_grace_period_seconds" {
  description = "Grace period before ALB health checks count against the task."
  type        = number
  default     = 60
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
