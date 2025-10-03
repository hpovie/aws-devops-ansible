#!/bin/bash
echo "🚀 Deploying Terraform Infrastructure"
cd "$(dirname "$0")/../terraform"

echo "1. Initializing Terraform..."
terraform init

echo "2. Planning infrastructure..."
terraform plan

echo "3. Applying configuration..."
terraform apply -auto-approve

echo "✅ Terraform deployment complete!"
