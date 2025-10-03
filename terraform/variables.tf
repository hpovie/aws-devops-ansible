variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "devops-learning"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
