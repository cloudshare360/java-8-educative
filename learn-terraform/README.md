# Learn Terraform — Step-by-Step Guide

Welcome to the **Learn Terraform** guide! This directory walks you through Terraform from zero to a real-world AWS Backup Plan.

---

## 🗺️ Learning Path

| Step | Topic | Folder |
|------|-------|--------|
| 1 | Installation & Setup | `step-01-installation/` |
| 2 | Terraform Basics | `step-02-basics/` |
| 3 | Your First Terraform Project | `step-03-first-project/` |
| 4 | State Management | `step-04-state-management/` |
| 5 | AWS Backup Plan (Real-World) | `step-05-aws-backup-plan/` |

---

## 🔑 Prerequisites

- An AWS account (free tier is fine for learning)
- AWS CLI installed and configured (`aws configure`)
- Basic command-line knowledge

---

## 🧩 What Is Terraform?

**Terraform** is an open-source **Infrastructure as Code (IaC)** tool created by HashiCorp.  
Instead of clicking through the AWS Console, you write **configuration files** that describe the cloud resources you want, and Terraform creates them for you — repeatably and consistently.

### Core Benefits

| Benefit | Description |
|---------|-------------|
| **Declarative** | You describe the desired end state, not the steps to get there |
| **Multi-cloud** | Works with AWS, Azure, GCP, and hundreds of other providers |
| **Version-controlled** | Infrastructure lives in Git alongside your application code |
| **Idempotent** | Running it multiple times produces the same result |
| **Plan before apply** | Preview changes before they happen |

---

## ⚡ Quick Start (5-minute taste)

```bash
# 1. Install Terraform (see step-01-installation)
terraform -version

# 2. Write a tiny config
echo 'output "hello" { value = "Hello, Terraform!" }' > main.tf

# 3. Initialize
terraform init

# 4. Preview
terraform plan

# 5. Apply
terraform apply
```

---

## 📖 Follow the Steps in Order

1. **[Step 1 — Installation & Setup](./step-01-installation/README.md)**
2. **[Step 2 — Terraform Basics](./step-02-basics/README.md)**
3. **[Step 3 — Your First Project](./step-03-first-project/README.md)**
4. **[Step 4 — State Management](./step-04-state-management/README.md)**
5. **[Step 5 — AWS Backup Plan](./step-05-aws-backup-plan/README.md)**

---

## 📚 Additional Resources

- [Terraform Official Docs](https://developer.hashicorp.com/terraform/docs)
- [Terraform Registry (providers & modules)](https://registry.terraform.io/)
- [AWS Provider Docs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [HashiCorp Learn](https://developer.hashicorp.com/terraform/tutorials)
