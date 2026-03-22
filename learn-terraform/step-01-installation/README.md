# Step 1 — Installing Terraform & Configuring AWS

## 1.1 Install Terraform

### macOS (Homebrew)
```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
terraform -version
```

### Ubuntu / Debian
```bash
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common
wget -O- https://apt.releases.hashicorp.com/gpg | \
  gpg --dearmor | \
  sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
  https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt update && sudo apt install terraform
terraform -version
```

### Windows (Chocolatey)
```powershell
choco install terraform
terraform -version
```

### Manual Install (any OS)
1. Download the ZIP from https://developer.hashicorp.com/terraform/downloads
2. Unzip and move the `terraform` binary to a directory on your `PATH`
3. Verify: `terraform -version`

---

## 1.2 Install the AWS CLI

```bash
# macOS
brew install awscli

# Ubuntu/Debian
sudo apt install awscli

# Verify
aws --version
```

---

## 1.3 Configure AWS Credentials

You need an IAM user with **programmatic access** (access key + secret key).

```bash
aws configure
```

You will be prompted for:
```
AWS Access Key ID [None]:     <your-access-key-id>
AWS Secret Access Key [None]: <your-secret-access-key>
Default region name [None]:   us-east-1
Default output format [None]: json
```

> ⚠️ **Security best practice:** Never commit AWS credentials to Git.  
> Use environment variables or AWS SSO / IAM roles for production.

### Using Environment Variables (alternative)
```bash
export AWS_ACCESS_KEY_ID="your-access-key-id"
export AWS_SECRET_ACCESS_KEY="your-secret-access-key"
export AWS_DEFAULT_REGION="us-east-1"
```

---

## 1.4 Verify Everything Works

```bash
# Terraform is installed
terraform -version
# Expected: Terraform v1.x.x

# AWS CLI is configured
aws sts get-caller-identity
# Expected: JSON with your Account ID and IAM user ARN
```

---

## 1.5 VS Code Extensions (optional but recommended)

Install the **HashiCorp Terraform** extension for:
- Syntax highlighting
- Auto-completion
- `terraform fmt` on save

```
ext install HashiCorp.terraform
```

---

## ✅ Checklist

- [ ] `terraform -version` succeeds
- [ ] `aws --version` succeeds
- [ ] `aws sts get-caller-identity` returns your account info
- [ ] VS Code extension installed (optional)

---

➡️ **Next:** [Step 2 — Terraform Basics](../step-02-basics/README.md)
