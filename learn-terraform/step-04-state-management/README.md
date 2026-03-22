# Step 4 — Terraform State Management

## Why State Matters

Terraform records every resource it manages in a **state file** (`terraform.tfstate`).  
This is how Terraform knows what exists, what needs to change, and what to destroy.

```
Your .tf files  →  terraform plan  →  compares against state  →  diff = actions
```

---

## 4.1 Local State (default, fine for learning)

By default Terraform writes `terraform.tfstate` to the current directory.

```bash
cat terraform.tfstate   # JSON representation of all managed resources
```

⚠️ **Problems with local state in a team:**
- Two people running `apply` simultaneously can corrupt state
- State is lost if the local machine is wiped
- Hard to share across CI/CD pipelines

---

## 4.2 Remote State with S3 + DynamoDB (production standard)

For real projects, store state in **S3** and use **DynamoDB** for state locking.

### 4.2.1 Create the S3 bucket & DynamoDB table for state (one-time setup)

```bash
# Create the state bucket (replace with a unique name)
aws s3api create-bucket \
  --bucket my-terraform-state-bucket-unique \
  --region us-east-1

# Enable versioning on the state bucket
aws s3api put-bucket-versioning \
  --bucket my-terraform-state-bucket-unique \
  --versioning-configuration Status=Enabled

# Create the DynamoDB table for locking
aws dynamodb create-table \
  --table-name terraform-state-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region us-east-1
```

### 4.2.2 Configure the S3 backend in your Terraform config

```hcl
# providers.tf (or backend.tf)
terraform {
  required_version = ">= 1.3.0"

  backend "s3" {
    bucket         = "my-terraform-state-bucket-unique"
    key            = "learn-terraform/step-04/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
```

After adding the backend block, run:
```bash
terraform init
# Terraform asks: "Do you want to copy existing state to the new backend?" → yes
```

---

## 4.3 Useful State Commands

```bash
# List all resources in state
terraform state list

# Show details of a specific resource
terraform state show aws_s3_bucket.this

# Remove a resource from state (without destroying it)
terraform state rm aws_s3_bucket.this

# Import an existing AWS resource into state
terraform import aws_s3_bucket.this my-existing-bucket-name

# Move a resource to a new address (after renaming)
terraform state mv aws_s3_bucket.old_name aws_s3_bucket.new_name
```

---

## 4.4 Workspaces (Managing Multiple Environments)

Terraform **workspaces** let you manage multiple environments (dev/staging/prod) with a single config.

```bash
# List workspaces (default is created automatically)
terraform workspace list

# Create and switch to a new workspace
terraform workspace new staging
terraform workspace new prod

# Switch between workspaces
terraform workspace select dev

# Current workspace is available as: terraform.workspace
```

Use it in your config:
```hcl
locals {
  env = terraform.workspace   # "default", "staging", "prod"
}

resource "aws_s3_bucket" "this" {
  bucket = "my-bucket-${local.env}"
}
```

---

## 4.5 State Security Best Practices

| Practice | Why |
|----------|-----|
| Enable S3 versioning on state bucket | Recover from accidental state corruption |
| Enable S3 server-side encryption | State may contain sensitive data |
| Use DynamoDB locking | Prevent concurrent apply conflicts |
| Restrict S3 bucket access to CI/CD only | Least-privilege access |
| Never commit `terraform.tfstate` to Git | May contain secrets |

---

## ✅ Key Takeaways

- State is how Terraform tracks reality
- Use remote state (S3 + DynamoDB) for any real project
- Workspaces help manage multiple environments
- Never commit state files to Git

---

➡️ **Next:** [Step 5 — AWS Backup Plan](../step-05-aws-backup-plan/README.md)
