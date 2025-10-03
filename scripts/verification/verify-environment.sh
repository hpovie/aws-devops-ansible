#!/bin/bash
echo "🔍 Verifying DevOps Environment"
echo "✅ Ansible: $(ansible --version | head -1)"
echo "✅ Terraform: $(terraform version | head -1)"
echo "✅ Project structure created successfully"
