# AWS Security Foundation

[![checks](https://github.com/austingurley/aws-security-foundation/actions/workflows/checks.yml/badge.svg)](https://github.com/austingurley/aws-security-foundation/actions/workflows/checks.yml)

Terraform for the logging layer of a cloud SOC lab. It records AWS API activity in every Region, stores it securely, and makes it searchable. [`aws-detection-lab`](https://github.com/austingurley/aws-detection-lab) builds threat detections on top.

```mermaid
flowchart LR
  A[AWS API activity] --> B[CloudTrail, all Regions]
  B --> C[(S3 archive, 1 year)]
  B --> D[CloudWatch Logs, 90 days]
  D --> E[aws-detection-lab]
```

## What it creates

| Component | Security choices |
|---|---|
| CloudTrail | Multi-Region, with log file validation to reveal tampering |
| Log archive (S3) | Public access blocked, encrypted, versioned, HTTPS only, writable only by this trail |
| CloudWatch log group | Written through a least-privilege IAM role that only this trail can use |
| Budget | Emails at 50% and 100% of a $10 monthly limit, ignoring credits |
| Terraform state (S3) | Private, versioned, encrypted, with state locking |

## Design decisions

- **Multi-Region trail:** IAM activity is recorded in `us-east-1`. A trail covering only `us-east-2` would miss changes to users, roles and access keys.
- **Management events only:** the first copy is free. The trade-off is no visibility into individual S3 object reads.
- **S3-managed encryption:** avoids the $1 monthly cost of a customer-managed KMS key, at the cost of key-level access control and auditing.
- **Automated checks:** every push runs formatting, validation and a Checkov security scan. [`.checkov.yaml`](.checkov.yaml) explains each skipped check.

## Deploy

Requires Terraform 1.11+ and an AWS CLI profile.

```sh
# 1. Create the state bucket (once)
cd bootstrap
echo 'aws_profile = "<YOUR_AWS_PROFILE>"' > terraform.tfvars
terraform init && terraform apply
cd ..

# 2. Deploy the foundation
cp backend.hcl.example backend.hcl            # then fill in
cp terraform.tfvars.example terraform.tfvars  # then fill in
terraform init -backend-config=backend.hcl
terraform plan
terraform apply
```
