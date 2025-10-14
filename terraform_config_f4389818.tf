terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = "us-west-2" # You can change this to your preferred region
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-unique-bucket-name-123456" # Replace with a globally unique name
}

output "bucket_id" {
  value = aws_s3_bucket.my_bucket.id
}