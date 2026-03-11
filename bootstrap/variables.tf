variable "aws_region" {
  description = "AWS region used for the bootstrap resources."
  type        = string
  default     = "eu-central-1"
}

variable "project" {
  description = "Project slug used in resource names."
  type        = string
  default     = "technical-task"
}

variable "environment" {
  description = "Environment name used in resource names."
  type        = string
  default     = "dev"
}

variable "state_bucket_name" {
  description = "Optional explicit name for the Terraform state bucket."
  type        = string
  default     = null
}

variable "lock_table_name" {
  description = "Optional explicit name for the DynamoDB lock table."
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags applied to all bootstrap resources."
  type        = map(string)
  default     = {}
}
