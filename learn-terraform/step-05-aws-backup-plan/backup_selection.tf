# ──────────────────────────────────────────────────────────────────────────────
# AWS Backup Selection
#
# Defines WHICH resources to back up.
# This example uses tag-based selection: any resource tagged
#   Backup = "true"
# is automatically included.
#
# You can also add specific resource ARNs to the `resources` list.
# ──────────────────────────────────────────────────────────────────────────────

resource "aws_backup_selection" "tag_based" {
  name         = "${local.name_prefix}-tag-selection"
  plan_id      = aws_backup_plan.main.id
  iam_role_arn = aws_iam_role.backup.arn

  # Tag-based selection — backs up any resource with Backup=true
  selection_tag {
    type  = "STRINGEQUALS"
    key   = "Backup"
    value = "true"
  }

  # Optional: also include resources with Environment matching the current env
  selection_tag {
    type  = "STRINGEQUALS"
    key   = "Environment"
    value = var.environment
  }
}

# ──────────────────────────────────────────────────────────────────────────────
# Example: ARN-based selection (add specific resource ARNs directly)
# Uncomment and edit to include specific resources by ARN.
# ──────────────────────────────────────────────────────────────────────────────

# resource "aws_backup_selection" "arn_based" {
#   name         = "${local.name_prefix}-arn-selection"
#   plan_id      = aws_backup_plan.main.id
#   iam_role_arn = aws_iam_role.backup.arn
#
#   resources = [
#     "arn:aws:dynamodb:us-east-1:123456789012:table/my-important-table",
#     "arn:aws:s3:::my-important-bucket",
#     "arn:aws:rds:us-east-1:123456789012:db:my-rds-instance",
#   ]
# }
