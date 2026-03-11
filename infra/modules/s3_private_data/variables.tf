variable "name_prefix" {
  description = "Prefix used for naming the S3 bucket."
  type        = string
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
