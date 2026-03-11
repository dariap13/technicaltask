variable "name" {
  description = "Base name used for the ALB and target group."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the ALB target group is created."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs used by the ALB."
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group attached to the ALB."
  type        = string
}

variable "target_port" {
  description = "Port exposed by the target ECS service."
  type        = number
}

variable "health_check_path" {
  description = "HTTP path used for target group health checks."
  type        = string
}

variable "health_check_matcher" {
  description = "HTTP matcher used by the target group health checks."
  type        = string
  default     = "200-399"
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
