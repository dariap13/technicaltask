variable "name_prefix" {
  description = "Prefix used for naming the database resources."
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs used by the DB subnet group."
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups attached to the RDS instance."
  type        = list(string)
}

variable "db_name" {
  description = "Initial PostgreSQL database name."
  type        = string
}

variable "username" {
  description = "PostgreSQL master username."
  type        = string
}

variable "port" {
  description = "PostgreSQL port."
  type        = number
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
}

variable "allocated_storage" {
  description = "Initial RDS storage in GiB."
  type        = number
}

variable "max_allocated_storage" {
  description = "Maximum RDS storage autoscaling in GiB."
  type        = number
}

variable "backup_retention_period" {
  description = "Automated backup retention period in days."
  type        = number
}

variable "multi_az" {
  description = "Whether the database is Multi-AZ."
  type        = bool
}

variable "engine_version" {
  description = "Optional explicit PostgreSQL engine version."
  type        = string
  default     = null
}

variable "skip_final_snapshot" {
  description = "Whether to skip the final snapshot on destroy."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Prevent accidental database deletion. Should be true in production."
  type        = bool
  default     = false
}

variable "apply_immediately" {
  description = "Apply changes immediately instead of during the next maintenance window."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
