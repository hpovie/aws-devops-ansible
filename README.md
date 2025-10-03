# DevOps Ansible AWS Infrastructure

A complete local DevOps environment with AWS services running on LocalStack, managed by Terraform and Ansible.

## 🏗️ Architecture

- **LocalStack** - Local AWS cloud stack
- **Terraform** - Infrastructure as Code
- **Ansible** - Configuration management
- **AWS Services**: S3, DynamoDB, Lambda, IAM

## 📁 Project Structure

```
aws-devops-ansible/
├── terraform/           # Infrastructure as Code
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   └── outputs.tf
├── scripts/             # Automation scripts
│   ├── deployment/
│   ├── verification/
│   └── setup/
├── configs/             # Configuration files
├── tests/               # Test scripts
├── docs/                # Documentation
├── deploy.sh            # Main deployment script
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Docker
- Terraform
- AWS CLI
- Ansible

### Setup
1. Start LocalStack:
   ```bash
   ./scripts/setup/start-localstack.sh
   ```

2. Deploy infrastructure:
   ```bash
   ./deploy.sh
   ```

3. Verify deployment:
   ```bash
   ./scripts/verification/verify-environment.sh
   ```

## 📊 Deployed Resources

- **S3 Buckets**: 
  - `devops-learning-dev-data`
  - `devops-learning-dev-logs`
- **DynamoDB Table**: `devops-learning-dev-table`
- **Lambda Functions**: 
  - `devops-test-function`
  - `devops-learning-dev-lambda`
- **IAM Role**: `devops-learning-dev-lambda-role`

## 🛠️ Usage

### Test S3
```bash
aws --endpoint-url=http://localhost:4566 s3 ls s3://devops-learning-dev-data/
```

### Test DynamoDB
```bash
aws --endpoint-url=http://localhost:4566 dynamodb scan --table-name devops-learning-dev-table
```

### Test Lambda
```bash
aws --endpoint-url=http://localhost:4566 lambda invoke \
    --function-name devops-learning-dev-lambda \
    --payload '{"name": "Test"}' \
    --cli-binary-format raw-in-base64-out output.json
```

## 🔧 Development

This project demonstrates:
- Infrastructure as Code with Terraform
- Local AWS development with LocalStack
- DevOps automation scripts
- Multi-service cloud architecture

## 📝 License

MIT License
