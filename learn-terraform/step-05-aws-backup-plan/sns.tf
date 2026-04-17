# ──────────────────────────────────────────────────────────────────────────────
# SNS Topic for AWS Backup Event Notifications
#
# AWS Backup can publish events to SNS so you are notified when:
#   - A backup job starts, completes, or fails
#   - A restore job starts, completes, or fails
#   - A recovery point is deleted
# ──────────────────────────────────────────────────────────────────────────────

resource "aws_sns_topic" "backup_notifications" {
  name = "${local.name_prefix}-backup-notifications"

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-backup-notifications"
  })
}

# Allow AWS Backup to publish to this SNS topic
data "aws_iam_policy_document" "backup_sns" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }

    actions   = ["sns:Publish"]
    resources = [aws_sns_topic.backup_notifications.arn]
  }
}

resource "aws_sns_topic_policy" "backup_notifications" {
  arn    = aws_sns_topic.backup_notifications.arn
  policy = data.aws_iam_policy_document.backup_sns.json
}

# Optional email subscription — only created when notification_email is set
resource "aws_sns_topic_subscription" "backup_email" {
  count = var.notification_email != "" ? 1 : 0

  topic_arn = aws_sns_topic.backup_notifications.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

# Wire the vault to the SNS topic for event notifications
resource "aws_backup_vault_notifications" "main" {
  backup_vault_name   = aws_backup_vault.main.name
  sns_topic_arn       = aws_sns_topic.backup_notifications.arn

  backup_vault_events = [
    "BACKUP_JOB_STARTED",
    "BACKUP_JOB_COMPLETED",
    "BACKUP_JOB_FAILED",
    "RESTORE_JOB_STARTED",
    "RESTORE_JOB_COMPLETED",
    "RESTORE_JOB_FAILED",
    "RECOVERY_POINT_MODIFIED",
  ]
}
