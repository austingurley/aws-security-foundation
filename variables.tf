variable "region" {
  description = "Region for all regional resources."
  type        = string
  default     = "us-east-2"
}

variable "aws_profile" {
  description = "AWS CLI profile. Leave null to use ambient credentials."
  type        = string
  default     = null
}

variable "alert_email" {
  description = "Address that receives budget alerts."
  type        = string

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email must be a valid email address."
  }
}

variable "monthly_budget_usd" {
  description = "Monthly usage, before credits, that triggers budget alerts."
  type        = number
  default     = 10
}

variable "log_group_retention_days" {
  description = "Days that logs stay searchable in CloudWatch Logs."
  type        = number
  default     = 90
}

variable "log_archive_retention_days" {
  description = "Days that logs stay in the S3 archive."
  type        = number
  default     = 365
}
