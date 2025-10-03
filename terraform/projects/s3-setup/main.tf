resource "aws_s3_bucket" "devops_learning_bucket" {
  bucket = "devops-learning-bucket-${random_id.bucket_suffix.hex}"
  
  tags = {
    Name        = "DevOps Learning Bucket"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.devops_learning_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

output "s3_bucket_name" {
  description = "Name of the created S3 bucket"
  value = aws_s3_bucket.devops_learning_bucket.bucket
}
