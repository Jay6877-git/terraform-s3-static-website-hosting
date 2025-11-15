# Terraform S3 Static Website

This repo uses Terraform to:

- Create an S3 bucket configured for static website hosting.
- Attach a public-read bucket policy.
- Upload all files from a local folder to the bucket (HTML/CSS/JS/images) with correct `Content-Type` metadata.
- Output the S3 website endpoint URL.

It’s a minimal, intentionally simple setup for learning Terraform with S3 static sites. Not production-grade, no HTTPS, no CloudFront.

---

## Prerequisites

You need:

- An AWS account.
- An IAM user/role with permissions for S3 and (optionally) IAM:
  - `s3:CreateBucket`, `s3:PutBucketPolicy`, `s3:PutObject`, `s3:DeleteBucket`, etc.
- Terraform installed (v1.x is fine).
- AWS credentials configured locally via one of:
  - `aws configure` (default profile), or
  - `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` env vars, or
  - any other standard AWS auth method.

---

## Project Structure

Example layout (what this repo roughly looks like):

```text
.
├── provider.tf        # AWS provider + region/profile configuration
├── s3.tf              # S3 bucket, website config, bucket policy, object uploads
├── output.tf          # Outputs (e.g., website endpoint)
├── docs/              # Local website content that gets uploaded to S3
│   ├── index.html
│   └── style.css
└── .gitignore
