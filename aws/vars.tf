variable "name" {
  type    = string
  default = null
}

variable "aws_region" {
  description = "The region for AWS resources."
  type        = string
  default     = "ap-southeast-1"
}

variable "aws_role_arn" {
  description = "The role to assume for AWS operations."
  type        = string
  default     = null
}

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of `dev`, `staging`, `prod`."
  }
}
