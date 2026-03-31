variable "environment" {
  description = "Environment name (dev, qa, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "qa", "prod"], var.environment)
    error_message = "Environment must be dev, qa, or prod."
  }
}

variable "kms_key_id" {
  description = "KMS key ID for log encryption"
  type        = string
  default     = null
}

variable "failed_login_threshold" {
  description = "Number of failed logins to trigger alert"
  type        = number
  default     = 10

  validation {
    condition     = var.failed_login_threshold > 0
    error_message = "Failed login threshold must be greater than 0."
  }
}

variable "policy_violation_threshold" {
  description = "Number of policy violations per hour to trigger alert"
  type        = number
  default     = 50

  validation {
    condition     = var.policy_violation_threshold > 0
    error_message = "Policy violation threshold must be greater than 0."
  }
}

variable "security_team_emails" {
  description = "List of email addresses for security team notifications"
  type        = list(string)
  default     = []
}

variable "slack_webhook_url" {
  description = "Slack webhook URL for notifications (stored in AWS Secrets Manager)"
  type        = string
  default     = ""
  sensitive   = true
}

variable "tags" {
  description = "Additional tags for resources"
  type        = map(string)
  default     = {}
}
