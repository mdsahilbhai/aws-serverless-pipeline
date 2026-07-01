# 🚀 Automated Serverless Data Processing Pipeline

An event-driven, serverless data pipeline built on AWS. This project demonstrates Infrastructure as Code (IaC) principles using Terraform, serverless application logic with Python, and continuous integration via GitHub Actions.

## 📋 Project Overview
This architecture is designed to automatically process incoming data files (e.g., CSV, JSON) as soon as they are uploaded. It eliminates the need for standing compute resources (like EC2 instances), reducing costs and operational overhead.

**Core Workflow:**
1. **Trigger:** A file is uploaded to an AWS S3 Bucket.
2. **Compute:** The S3 upload event automatically triggers an AWS Lambda function.
3. **Process:** The Python-based Lambda function parses the data.
4. **Store:** The processed results and metadata are written to an Amazon DynamoDB table.

## 🛠️ Technologies & Tools
* **Cloud Provider:** Amazon Web Services (AWS)
* **Infrastructure as Code:** Terraform
* **Application Logic:** Python 3.9 (boto3)
* **CI/CD:** GitHub Actions

## 🏗️ Project Structure
```text
aws-serverless-pipeline/
├── src/
│   └── lambda_function/
│       └── app.py              # Core Python data processing logic
├── terraform/
│   └── main.tf                 # Terraform IaC definition
├── .github/
│   └── workflows/
│       └── deploy.yml          # GitHub Actions CI/CD pipeline
└── README.md