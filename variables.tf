variable "app_version" {
  description = "Version of the app being deployed"
  type        = string
  default     = "1.0.0"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "deployed_at" {
  description = "Deployment timestamp"
  type        = string
  default     = "unknown"
}