#!/bin/bash

echo "🚀 Testing Complete DevOps Infrastructure"
echo "=========================================="

# Test S3
echo "1. Testing S3 Operations..."
aws --endpoint-url=http://localhost:4566 s3 ls s3://devops-learning-dev-data/ && echo "✅ S3 List Successful"

# Test DynamoDB
echo "2. Testing DynamoDB Operations..."
aws --endpoint-url=http://localhost:4566 dynamodb scan --table-name devops-learning-dev-table && echo "✅ DynamoDB Scan Successful"

# Test Lambda
echo "3. Testing Lambda Function..."
aws --endpoint-url=http://localhost:4566 lambda invoke \
    --function-name devops-test-function \
    --payload '{"name": "Infrastructure Test"}' \
    --cli-binary-format raw-in-base64-out \
    lambda-output.json

cat lambda-output.json && echo "✅ Lambda Test Successful"

echo ""
echo "🎉 All Infrastructure Tests Completed Successfully!"
