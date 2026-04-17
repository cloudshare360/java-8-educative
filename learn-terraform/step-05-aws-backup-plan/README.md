# Step 5 — AWS Backup Plan with Terraform

This is the real-world capstone. You will create a **complete AWS Backup solution** using Terraform, including:

- An **AWS Backup Vault** (secure, encrypted storage for backups)
- An **AWS Backup Plan** with multiple backup rules
- An **AWS Backup Selection** (which resources to back up — DynamoDB + S3)
- An **IAM Role** for AWS Backup to assume
- A **KMS Key** to encrypt the backup vault
- Supporting **SNS notifications** for backup events

---

## 5.1 Architecture

```
┌─────────────────────────────────────────────────────┐
│                  AWS Backup                         │
│                                                     │
│  ┌──────────────┐    ┌────────────────────────────┐ │
│  │  Backup Plan │───▶│      Backup Vault           │ │
│  │              │    │  (KMS-encrypted)            │ │
│  │  Rule 1:     │    └────────────────────────────┘ │
│  │  Daily 2AM   │                                   │
│  │  Retain 35d  │    ┌────────────────────────────┐ │
│  │              │    │   Backup Selection          │ │
│  │  Rule 2:     │    │   (Tag-based: Backup=true) │ │
│  │  Weekly Sun  │◀───│                            │ │
│  │  Retain 90d  │    └────────────────────────────┘ │
│  │              │                                   │
│  │  Rule 3:     │    ┌────────────────────────────┐ │
│  │  Monthly 1st │    │   IAM Role                 │ │
│  │  Retain 1yr  │    │   (AWSBackupServiceRole)   │ │
│  └──────────────┘    └────────────────────────────┘ │
└─────────────────────────────────────────────────────┘
         │
         ▼
  ┌─────────────┐    ┌──────────────┐
  │  DynamoDB   │    │  S3 Bucket   │
  │  (tagged)   │    │  (tagged)    │
  └─────────────┘    └──────────────┘
```

---

## 5.2 Project Structure

```
step-05-aws-backup-plan/
├── README.md
├── providers.tf          ← AWS provider config
├── variables.tf          ← All input variables
├── kms.tf                ← KMS key for vault encryption
├── iam.tf                ← IAM role for AWS Backup
├── backup_vault.tf       ← Backup vault
├── backup_plan.tf        ← Backup plan with 3 rules
├── backup_selection.tf   ← Resource selection (tag-based)
├── sns.tf                ← SNS topic for notifications
├── outputs.tf            ← Exported values
└── terraform.tfvars.example
```

---

## 5.3 How to Deploy

```bash
cd step-05-aws-backup-plan

# 1. Copy and edit variable values
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values

# 2. Initialize
terraform init

# 3. Format & validate
terraform fmt
terraform validate

# 4. Preview
terraform plan

# 5. Apply
terraform apply
```

---

## 5.4 Backup Rules Explained

| Rule | Schedule | Start Window | Completion Window | Retention | Use Case |
|------|----------|--------------|-------------------|-----------|----------|
| **Daily** | Every day at 2:00 AM UTC | 2 hours | 6 hours | 35 days | Point-in-time recovery within a month |
| **Weekly** | Every Sunday at 3:00 AM UTC | 2 hours | 8 hours | 90 days | Quarterly recovery window |
| **Monthly** | 1st of every month at 4:00 AM UTC | 2 hours | 12 hours | 365 days | Annual compliance & auditing |

Larger completion windows are given to longer-running backup types (weekly and monthly may cover more resources).

---

## 5.5 Tagging Resources for Backup

The backup selection uses **tag-based targeting**. Any AWS resource tagged with:

```
Backup = "true"
```

will be automatically included in the backup plan.

To tag an existing DynamoDB table via CLI:
```bash
aws dynamodb tag-resource \
  --resource-arn arn:aws:dynamodb:us-east-1:123456789012:table/my-table \
  --tags Key=Backup,Value=true
```

---

## 5.6 Cleanup

```bash
terraform destroy
```

> ⚠️ AWS Backup Vaults with recovery points cannot be deleted until all recovery points are removed. Use the AWS Console or CLI to delete recovery points first if needed.

---

## 5.7 Going Further

- Add **cross-region copy** to replicate backups to a DR region
- Add **cross-account copy** to send backups to a separate AWS account
- Integrate with **AWS Organizations** for org-wide backup governance
- Set **lifecycle policies** to move backups to cold storage after 30 days

---

➡️ You've completed the Terraform learning path! 🎉

See the [main README](../README.md) for additional resources.
