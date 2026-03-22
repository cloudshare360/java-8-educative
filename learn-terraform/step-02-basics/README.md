# Step 2 — Terraform Basics

This step explains the core building blocks of Terraform using small, runnable examples.

---

## 2.1 Terraform Configuration Language (HCL)

Terraform uses **HCL (HashiCorp Configuration Language)** — a human-readable, declarative language stored in `.tf` files.

```hcl
# A comment looks like this

# Block syntax:
block_type "label1" "label2" {
  argument = "value"
}
```

---

## 2.2 Key Concepts

### 2.2.1 Providers

A **provider** is a plugin that lets Terraform talk to an external API (AWS, Azure, GCP, GitHub, etc.).

```hcl
# providers.tf
terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

### 2.2.2 Resources

A **resource** is a piece of infrastructure (an S3 bucket, an EC2 instance, a VPC, etc.).

```hcl
# main.tf
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-learning-bucket-12345"

  tags = {
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
```

Syntax: `resource "<PROVIDER>_<TYPE>" "<LOCAL_NAME>" { ... }`

### 2.2.3 Variables

**Input variables** make configurations reusable.

```hcl
# variables.tf
variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}
```

Use a variable with `var.<name>`:

```hcl
provider "aws" {
  region = var.region
}
```

Set variables at runtime:
```bash
# Option 1: command-line flag
terraform apply -var="bucket_name=my-bucket-123"

# Option 2: terraform.tfvars file
echo 'bucket_name = "my-bucket-123"' > terraform.tfvars

# Option 3: environment variable
export TF_VAR_bucket_name="my-bucket-123"
```

### 2.2.4 Outputs

**Output values** expose information after `apply` (e.g., the ARN of a created resource).

```hcl
# outputs.tf
output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.my_bucket.arn
}
```

### 2.2.5 Data Sources

**Data sources** read existing infrastructure (not managed by this Terraform config).

```hcl
# Look up the current AWS account ID without creating anything
data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}
```

### 2.2.6 Locals

**Local values** are named expressions you can reuse within a module.

```hcl
locals {
  common_tags = {
    Project     = "LearnTerraform"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket" "example" {
  bucket = "example-bucket"
  tags   = local.common_tags
}
```

---

## 2.3 Core Terraform Workflow

```
terraform init    →  Download providers & modules
terraform fmt     →  Auto-format .tf files
terraform validate→  Check syntax & logic
terraform plan    →  Preview changes (dry run)
terraform apply   →  Apply changes to real infrastructure
terraform destroy →  Tear down all managed resources
```

### Lifecycle in Detail

| Command | What it Does |
|---------|-------------|
| `terraform init` | Downloads providers, sets up the backend |
| `terraform fmt` | Formats `.tf` files to canonical style |
| `terraform validate` | Validates configuration without calling APIs |
| `terraform plan` | Shows what will be created/modified/destroyed |
| `terraform apply` | Executes the plan (asks for confirmation) |
| `terraform apply -auto-approve` | Executes without confirmation prompt |
| `terraform destroy` | Removes all resources in the config |
| `terraform output` | Shows output values after apply |
| `terraform show` | Inspects current state |

---

## 2.4 Terraform State

Terraform tracks the resources it manages in a **state file** (`terraform.tfstate`).

- Created automatically after first `apply`
- **Never edit manually**
- Should be stored remotely in production (S3 + DynamoDB) — covered in Step 4

---

## 2.5 File Conventions

| File | Purpose |
|------|---------|
| `main.tf` | Primary resource definitions |
| `providers.tf` | Provider and Terraform version config |
| `variables.tf` | Input variable declarations |
| `outputs.tf` | Output value declarations |
| `locals.tf` | Local value definitions |
| `terraform.tfvars` | Variable value assignments (not committed to Git) |
| `.terraform/` | Provider plugins (auto-generated, in `.gitignore`) |
| `terraform.tfstate` | State file (never commit, use remote state) |

---

## 2.6 Example: Locals + Variables Together

```hcl
# variables.tf
variable "environment" {
  type    = string
  default = "dev"
}

# locals.tf
locals {
  name_prefix = "learn-tf-${var.environment}"
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# main.tf
resource "aws_s3_bucket" "example" {
  bucket = "${local.name_prefix}-bucket"
  tags   = local.common_tags
}
```

---

## ✅ Key Takeaways

- HCL is declarative — describe *what* you want, not *how* to create it
- Resources = cloud objects Terraform manages
- Variables = inputs for reusability
- Outputs = values exported after apply
- Data sources = read-only lookups of existing infrastructure
- Locals = intermediate computed values

---

➡️ **Next:** [Step 3 — Your First Project](../step-03-first-project/README.md)
