# Step 3 — Your First Terraform Project

In this step you will create a real AWS resource — an **S3 bucket** — using Terraform.  
This walks you through the full `init → plan → apply → destroy` workflow.

---

## 3.1 Project Structure

```
step-03-first-project/
├── README.md
├── providers.tf      ← Terraform & AWS provider config
├── variables.tf      ← Input variables
├── main.tf           ← S3 bucket resource
├── outputs.tf        ← Export the bucket name and ARN
└── terraform.tfvars  ← Your variable values (create locally, don't commit)
```

---

## 3.2 Steps

### Step A — Initialize the project
```bash
cd step-03-first-project
terraform init
```

You'll see Terraform download the AWS provider plugin.

### Step B — Create `terraform.tfvars`
```bash
cat > terraform.tfvars <<'EOF'
bucket_name = "my-learn-tf-bucket-20240101"
environment = "dev"
EOF
```

> ⚠️ S3 bucket names must be **globally unique**. Add your initials or a date to make it unique.

### Step C — Format & Validate
```bash
terraform fmt
terraform validate
# Expected: Success! The configuration is valid.
```

### Step D — Plan
```bash
terraform plan
```

Review the plan output. You should see `1 to add, 0 to change, 0 to destroy`.

### Step E — Apply
```bash
terraform apply
# Type 'yes' when prompted
```

### Step F — Verify in AWS
```bash
aws s3 ls | grep my-learn-tf-bucket
```

### Step G — Check Outputs
```bash
terraform output
```

### Step H — Destroy (clean up)
```bash
terraform destroy
# Type 'yes' when prompted
```

---

## 3.3 Understanding the Plan Output

```
Terraform will perform the following actions:

  # aws_s3_bucket.this will be created
  + resource "aws_s3_bucket" "this" {
      + arn                         = (known after apply)
      + bucket                      = "my-learn-tf-bucket-20240101"
      + id                          = (known after apply)
      ...
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

- `+` = will be **created**
- `~` = will be **updated in place**
- `-` = will be **destroyed**
- `-/+` = will be **destroyed and recreated**

---

## ✅ What You Learned

- How to structure a Terraform project
- Running the full `init → fmt → validate → plan → apply → destroy` cycle
- How to read Terraform plan output
- How to pass variables via `terraform.tfvars`

---

➡️ **Next:** [Step 4 — State Management](../step-04-state-management/README.md)
