variable "env" {
  description = "Deployment environment: sit | qa | uat | prod"
  type        = string
}

variable "region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "lambda_src_path" {
  description = "Path to Lambda source folder (passed by Jenkins at runtime)"
  type        = string
}

variable "lambda_memory" {
  description = "Lambda memory in MB"
  type        = number
  default     = 128
}

variable "lambda_timeout" {
  description = "Lambda timeout in seconds"
  type        = number
  default     = 30
}