# ──────────────────────────────────────────────────────────────────────────────
# AWS Backup Vault
# A vault is the storage container for recovery points (backups).
# ──────────────────────────────────────────────────────────────────────────────

resource "aws_backup_vault" "main" {
  name        = "${local.name_prefix}-vault"
  kms_key_arn = aws_kms_key.backup_vault.arn

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-vault"
  })
}

# ──────────────────────────────────────────────────────────────────────────────
# Vault Lock (optional — prevents accidental deletion of recovery points)
# Uncomment for compliance-sensitive workloads (PCI-DSS, HIPAA, etc.)
# WARNING: Once applied with min_retention_days, cannot be removed for 3 days.
# ──────────────────────────────────────────────────────────────────────────────

# resource "aws_backup_vault_lock_configuration" "main" {
#   backup_vault_name   = aws_backup_vault.main.name
#   min_retention_days  = 7
#   max_retention_days  = 365
#   changeable_for_days = 3
# }
