# ──────────────────────────────────────────────────────────────────────────────
# KMS Customer Managed Key for Backup Vault encryption
# ──────────────────────────────────────────────────────────────────────────────

data "aws_caller_identity" "current" {}

# Key policy document — allows root account and AWS Backup to use the key
data "aws_iam_policy_document" "backup_kms" {
  # Root account full control
  statement {
    sid    = "EnableRootAccess"
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }

    actions   = ["kms:*"]
    resources = ["*"]
  }

  # Allow AWS Backup service to use the key
  statement {
    sid    = "AllowAWSBackup"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }

    actions = [
      "kms:DescribeKey",
      "kms:GenerateDataKey*",
      "kms:Decrypt",
      "kms:ReEncrypt*",
      "kms:CreateGrant",
      "kms:ListGrants",
      "kms:RevokeGrant",
    ]

    resources = ["*"]
  }
}

resource "aws_kms_key" "backup_vault" {
  description             = "KMS key for ${local.name_prefix} backup vault"
  deletion_window_in_days = var.kms_deletion_window_days
  enable_key_rotation     = true
  policy                  = data.aws_iam_policy_document.backup_kms.json

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-backup-vault-key"
  })
}

resource "aws_kms_alias" "backup_vault" {
  name          = "alias/${local.name_prefix}-backup-vault"
  target_key_id = aws_kms_key.backup_vault.key_id
}
