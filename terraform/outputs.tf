output "s3_bucket_names" {
  description = "Names of the created S3 buckets"
  value = {
    data_bucket = aws_s3_bucket.data_bucket.bucket
    logs_bucket = aws_s3_bucket.logs_bucket.bucket
  }
}

output "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  value       = aws_dynamodb_table.basic_dynamodb_table.name
}

output "lambda_role_arn" {
  description = "ARN of the Lambda IAM role"
  value       = aws_iam_role.lambda_role.arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function"
  value       = aws_lambda_function.devops_lambda.function_name
}

output "lambda_function_arn" {
  description = "ARN of the Lambda function"
  value       = aws_lambda_function.devops_lambda.arn
}
