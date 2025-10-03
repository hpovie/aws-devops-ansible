#!/bin/bash
echo "🚀 Starting LocalStack..."
cd "$(dirname "$0")/../configs/localstack"

# Stop any running LocalStack
docker-compose down 2>/dev/null || true

# Start LocalStack
docker-compose up -d

# Wait for services to be ready
echo "Waiting for LocalStack to be ready..."
sleep 10

# Test if LocalStack is working
if awslocal s3 ls &>/dev/null; then
  echo "✅ LocalStack is running and accessible"
  echo "🌐 Endpoint: http://localhost:4566"
else
  echo "❌ LocalStack failed to start"
  exit 1
fi
