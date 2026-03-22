output "backup_vault_arn" {
  description = "ARN of the AWS Backup Vault"
  value       = aws_backup_vault.main.arn
}

output "backup_vault_name" {
  description = "Name of the AWS Backup Vault"
  value       = aws_backup_vault.main.name
}

output "backup_plan_id" {
  description = "ID of the AWS Backup Plan"
  value       = aws_backup_plan.main.id
}

output "backup_plan_arn" {
  description = "ARN of the AWS Backup Plan"
  value       = aws_backup_plan.main.arn
}

output "backup_plan_version" {
  description = "Version ID of the AWS Backup Plan (increments on each update)"
  value       = aws_backup_plan.main.version
}

output "backup_iam_role_arn" {
  description = "ARN of the IAM role used by AWS Backup"
  value       = aws_iam_role.backup.arn
}

output "kms_key_arn" {
  description = "ARN of the KMS key used to encrypt the backup vault"
  value       = aws_kms_key.backup_vault.arn
}

output "kms_key_alias" {
  description = "Alias of the KMS key"
  value       = aws_kms_alias.backup_vault.name
}

output "sns_topic_arn" {
  description = "ARN of the SNS topic for backup event notifications"
  value       = aws_sns_topic.backup_notifications.arn
}

output "tagging_instructions" {
  description = "Tag any resource with this tag to include it in backups"
  value       = "Add tag  Backup=true  to any AWS resource to include it in the backup plan"
}
