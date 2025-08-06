provider "aws" {
  region = "us-east-1"  # ✅ Match S3 bucket region
}

terraform {
  backend "s3" {
    bucket = "my-iac-s3-bucket-123456"
    key    = "state/terraform.tfstate"
    region = "us-east-1"
  }
}
