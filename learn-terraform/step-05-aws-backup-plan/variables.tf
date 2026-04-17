variable "region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name used as a prefix for all resource names"
  type        = string
  default     = "learn-tf"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
  default     = "dev"
}

# ──────────────────────────────────────────────
# KMS
# ──────────────────────────────────────────────
variable "kms_deletion_window_days" {
  description = "Number of days before a pending-deletion KMS key is deleted (7-30)"
  type        = number
  default     = 30
}

# ──────────────────────────────────────────────
# Backup Plan — Daily Rule
# ──────────────────────────────────────────────
variable "daily_schedule" {
  description = "Cron expression for the daily backup rule"
  type        = string
  default     = "cron(0 2 * * ? *)"   # Every day at 02:00 UTC
}

variable "daily_start_window" {
  description = "Minutes after scheduled time in which the backup must start"
  type        = number
  default     = 120   # 2 hours
}

variable "daily_completion_window" {
  description = "Minutes after the backup starts in which it must complete"
  type        = number
  default     = 360   # 6 hours
}

variable "daily_delete_after_days" {
  description = "Days to retain daily backups before deletion"
  type        = number
  default     = 35
}

# ──────────────────────────────────────────────
# Backup Plan — Weekly Rule
# ──────────────────────────────────────────────
variable "weekly_schedule" {
  description = "Cron expression for the weekly backup rule"
  type        = string
  default     = "cron(0 3 ? * SUN *)"   # Every Sunday at 03:00 UTC
}

variable "weekly_delete_after_days" {
  description = "Days to retain weekly backups before deletion"
  type        = number
  default     = 90
}

# ──────────────────────────────────────────────
# Backup Plan — Monthly Rule
# ──────────────────────────────────────────────
variable "monthly_schedule" {
  description = "Cron expression for the monthly backup rule"
  type        = string
  default     = "cron(0 4 1 * ? *)"   # 1st of each month at 04:00 UTC
}

variable "monthly_cold_storage_after_days" {
  description = "Days after which monthly backups are moved to cold storage (must be less than monthly_delete_after_days)"
  type        = number
  default     = 90
}

variable "monthly_delete_after_days" {
  description = "Days to retain monthly backups before deletion"
  type        = number
  default     = 365
}

# ──────────────────────────────────────────────
# SNS Notifications
# ──────────────────────────────────────────────
variable "notification_email" {
  description = "Email address to receive backup event notifications (optional)"
  type        = string
  default     = ""
}
