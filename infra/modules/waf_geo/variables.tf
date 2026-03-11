variable "name_prefix" {
  description = "Prefix used for naming the WAF resources."
  type        = string
}

variable "alb_arns" {
  description = "List of ALB ARNs associated with the web ACL."
  type        = list(string)
}

variable "allowed_country_codes" {
  description = "ISO country codes allowed to reach the ALBs."
  type        = list(string)
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
