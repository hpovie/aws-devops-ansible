#!/bin/bash
echo "🚀 Deploying DevOps Infrastructure"
echo "=================================="

# Start LocalStack if not running
if ! docker ps | grep -q localstack; then
    echo "Starting LocalStack..."
    docker start 9557d1cccbb0
    sleep 10
fi

# Deploy Terraform
cd ~/devops-projects/aws-devops-ansible/terraform
echo "1. Initializing Terraform..."
terraform init

echo "2. Planning infrastructure..."
terraform plan

echo "3. Applying configuration..."
terraform apply -auto-approve

echo "✅ Deployment complete!"
echo ""
echo "📋 Created resources:"
terraform output
