variable "aws_region" {
  description = "AWS region where the workload is deployed."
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

variable "availability_zone_count" {
  description = "How many availability zones should be used."
  type        = number
  default     = 2

  validation {
    condition     = var.availability_zone_count >= 2
    error_message = "At least two availability zones are required for the ALB and RDS subnet group."
  }
}

variable "vpc_cidr" {
  description = "CIDR range for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR ranges for public subnets."
  type        = list(string)
  default     = ["10.0.0.0/24", "10.0.1.0/24"]

  validation {
    condition     = length(var.public_subnet_cidrs) >= 2
    error_message = "Provide at least two public subnet CIDRs."
  }
}

variable "private_app_subnet_cidrs" {
  description = "CIDR ranges for private application subnets."
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24"]

  validation {
    condition     = length(var.private_app_subnet_cidrs) >= 2
    error_message = "Provide at least two private application subnet CIDRs."
  }
}

variable "private_db_subnet_cidrs" {
  description = "CIDR ranges for private database subnets."
  type        = list(string)
  default     = ["10.0.20.0/24", "10.0.21.0/24"]

  validation {
    condition     = length(var.private_db_subnet_cidrs) >= 2
    error_message = "Provide at least two private database subnet CIDRs."
  }
}

variable "single_nat_gateway" {
  description = "Use a single shared NAT gateway instead of one per AZ."
  type        = bool
  default     = true
}

variable "image_tag" {
  description = "Docker image tag that ECS should use."
  type        = string
  default     = "latest"
}

variable "frontend_ecr_repository_url" {
  description = "ECR repository URL for the frontend image, without the tag."
  type        = string
}

variable "backend_ecr_repository_url" {
  description = "ECR repository URL for the backend image, without the tag."
  type        = string
}

variable "frontend_container_port" {
  description = "Port exposed by the frontend container."
  type        = number
  default     = 3000
}

variable "backend_container_port" {
  description = "Port exposed by the backend container."
  type        = number
  default     = 8080
}

variable "frontend_cpu" {
  description = "Frontend ECS task CPU units."
  type        = number
  default     = 256
}

variable "frontend_memory" {
  description = "Frontend ECS task memory in MiB."
  type        = number
  default     = 512
}

variable "backend_cpu" {
  description = "Backend ECS task CPU units."
  type        = number
  default     = 512
}

variable "backend_memory" {
  description = "Backend ECS task memory in MiB."
  type        = number
  default     = 1024
}

variable "frontend_desired_count" {
  description = "Desired number of frontend tasks."
  type        = number
  default     = 1
}

variable "backend_desired_count" {
  description = "Desired number of backend tasks."
  type        = number
  default     = 2
}

variable "backend_min_capacity" {
  description = "Minimum number of backend tasks during auto scaling."
  type        = number
  default     = 2
}

variable "backend_max_capacity" {
  description = "Maximum number of backend tasks during auto scaling."
  type        = number
  default     = 6
}

variable "backend_cpu_target" {
  description = "Target average CPU utilization for backend auto scaling."
  type        = number
  default     = 60
}

variable "backend_memory_target" {
  description = "Target average memory utilization for backend auto scaling."
  type        = number
  default     = 75
}

variable "frontend_health_check_path" {
  description = "HTTP health check path for the frontend target group."
  type        = string
  default     = "/"
}

variable "backend_health_check_path" {
  description = "HTTP health check path for the backend target group."
  type        = string
  default     = "/health"
}

variable "db_name" {
  description = "Initial PostgreSQL database name."
  type        = string
  default     = "app"
}

variable "db_username" {
  description = "Master username for PostgreSQL."
  type        = string
  default     = "appuser"
}

variable "db_port" {
  description = "PostgreSQL port."
  type        = number
  default     = 5432
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Initial RDS allocated storage in GiB."
  type        = number
  default     = 20
}

variable "db_max_allocated_storage" {
  description = "Maximum autoscaled RDS storage in GiB."
  type        = number
  default     = 100
}

variable "db_backup_retention_period" {
  description = "How many days RDS automated backups should be kept."
  type        = number
  default     = 7
}

variable "db_multi_az" {
  description = "Whether the RDS instance should be Multi-AZ."
  type        = bool
  default     = false
}

variable "db_engine_version" {
  description = "Optional explicit PostgreSQL engine version."
  type        = string
  default     = null
}

variable "db_skip_final_snapshot" {
  description = "Skip final RDS snapshot on destroy."
  type        = bool
  default     = true
}

variable "allowed_country_codes" {
  description = "List of ISO country codes allowed through WAF."
  type        = list(string)
  default     = ["PL"]
}

variable "frontend_environment" {
  description = "Additional plain-text environment variables for the frontend container."
  type        = map(string)
  default     = {}
}

variable "backend_environment" {
  description = "Additional plain-text environment variables for the backend container."
  type        = map(string)
  default     = {}
}

variable "personal_data_prefix" {
  description = "Logical prefix under which JSON files are stored in S3."
  type        = string
  default     = "users/"
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention for ECS tasks."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Additional tags applied to all infrastructure resources."
  type        = map(string)
  default     = {}
}
