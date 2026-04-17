# ──────────────────────────────────────────────────────────────────────────────
# AWS Backup Plan
#
# A Backup Plan defines:
#   - When to take backups (schedule)
#   - Where to store them (vault)
#   - How long to keep them (lifecycle)
#
# This plan has three rules:
#   Rule 1: Daily   — 2 AM UTC,  keep 35 days
#   Rule 2: Weekly  — Sundays 3 AM UTC, keep 90 days
#   Rule 3: Monthly — 1st of month 4 AM UTC, keep 365 days
# ──────────────────────────────────────────────────────────────────────────────

resource "aws_backup_plan" "main" {
  name = "${local.name_prefix}-backup-plan"

  # ── Rule 1: Daily Backup ──────────────────────────────────────────────────
  rule {
    rule_name         = "daily-backup"
    target_vault_name = aws_backup_vault.main.name
    schedule          = var.daily_schedule
    start_window      = var.daily_start_window
    completion_window = var.daily_completion_window

    lifecycle {
      delete_after = var.daily_delete_after_days
    }

    recovery_point_tags = merge(local.common_tags, {
      BackupRule = "daily"
    })
  }

  # ── Rule 2: Weekly Backup ─────────────────────────────────────────────────
  rule {
    rule_name         = "weekly-backup"
    target_vault_name = aws_backup_vault.main.name
    schedule          = var.weekly_schedule
    start_window      = 120   # 2 hours
    completion_window = 480   # 8 hours

    lifecycle {
      delete_after = var.weekly_delete_after_days
    }

    recovery_point_tags = merge(local.common_tags, {
      BackupRule = "weekly"
    })
  }

  # ── Rule 3: Monthly Backup ────────────────────────────────────────────────
  rule {
    rule_name         = "monthly-backup"
    target_vault_name = aws_backup_vault.main.name
    schedule          = var.monthly_schedule
    start_window      = 120   # 2 hours
    completion_window = 720   # 12 hours

    lifecycle {
      # Move to cold storage after the configured period, then delete after 1 year
      cold_storage_after = var.monthly_cold_storage_after_days
      delete_after        = var.monthly_delete_after_days
    }

    recovery_point_tags = merge(local.common_tags, {
      BackupRule = "monthly"
    })
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-backup-plan"
  })
}
