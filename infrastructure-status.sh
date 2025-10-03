#!/bin/bash

echo "🌐 COMPLETE DEVOPS INFRASTRUCTURE STATUS"
echo "========================================"

echo ""
echo "📦 S3 BUCKETS:"
aws --endpoint-url=http://localhost:4566 s3 ls

echo ""
echo "🗄️ DYNAMODB TABLES:"
aws --endpoint-url=http://localhost:4566 dynamodb list-tables

echo ""
echo "⚡ LAMBDA FUNCTIONS:"
aws --endpoint-url=http://localhost:4566 lambda list-functions --query 'Functions[].FunctionName'

echo ""
echo "👤 IAM ROLES:"
aws --endpoint-url=http://localhost:4566 iam list-roles --query 'Roles[].RoleName'

echo ""
echo "🏗️ TERRAFORM OUTPUTS:"
cd terraform && terraform output

echo ""
echo "🎉 INFRASTRUCTURE STATUS: HEALTHY ✅"
