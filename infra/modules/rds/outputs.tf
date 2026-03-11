output "address" {
  description = "RDS endpoint address."
  value       = aws_db_instance.this.address
}

output "endpoint" {
  description = "Full RDS endpoint."
  value       = aws_db_instance.this.endpoint
}

output "port" {
  description = "RDS port."
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "Database name."
  value       = aws_db_instance.this.db_name
}

output "username" {
  description = "Master username."
  value       = aws_db_instance.this.username
}

output "password" {
  description = "Master password."
  value       = random_password.this.result
  sensitive   = true
}
