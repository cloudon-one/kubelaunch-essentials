variable "github_org" {
  description = "GitHub organization name"
  type        = string
}

variable "allowed_repositories" {
  description = "List of repository names allowed to assume the role"
  type        = list(string)
}

variable "state_bucket_arns" {
  description = "List of S3 bucket ARNs for Terraform state"
  type        = list(string)

  validation {
    condition     = alltrue([for arn in var.state_bucket_arns : can(regex("^arn:aws:s3:::", arn))])
    error_message = "All state bucket ARNs must be valid S3 ARNs."
  }
}

variable "dynamodb_table_arn" {
  description = "ARN of the DynamoDB table for state locking"
  type        = string

  validation {
    condition     = can(regex("^arn:aws:dynamodb:", var.dynamodb_table_arn))
    error_message = "Must be a valid DynamoDB table ARN."
  }
}

variable "managed_role_env_prefixes" {
  description = "Environment prefixes for IAM roles this CI principal may manage"
  type        = list(string)
  default     = ["dev", "qa", "prod"]
}

variable "tags" {
  description = "Additional tags for IAM resources"
  type        = map(string)
  default     = {}
}
