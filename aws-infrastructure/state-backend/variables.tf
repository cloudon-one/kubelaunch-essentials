variable "owner" {
  description = "Owner/organization name for resource naming"
  type        = string

  validation {
    condition     = length(var.owner) > 0 && can(regex("^[a-z0-9-]+$", var.owner))
    error_message = "Owner must be a non-empty lowercase alphanumeric string with hyphens."
  }
}

variable "state_bucket_name" {
  description = "Name of the existing S3 bucket for Terraform state"
  type        = string

  validation {
    condition     = length(var.state_bucket_name) >= 3 && length(var.state_bucket_name) <= 63
    error_message = "S3 bucket name must be between 3 and 63 characters."
  }
}

variable "tags" {
  description = "Additional tags for resources"
  type        = map(string)
  default     = {}
}
