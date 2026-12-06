terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# R-01 / R-02 / R-03: S3 bucket missing public access block & versioning
resource "aws_s3_bucket" "app_logs" {
  bucket = "iacsentinel-example-app-logs"
}

# R-08: EC2 instance missing IMDSv2 (http_tokens = "required")
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.micro"
}

# R-10: Symmetric KMS key missing enable_key_rotation = true
resource "aws_kms_key" "app_key" {
  description             = "Application encryption key"
  deletion_window_in_days = 10
}