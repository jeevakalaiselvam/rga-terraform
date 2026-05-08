terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    # Bucket must exist before running terraform init
    # One bucket, but each lambda/env/region gets its own state file path
    bucket = "rga-jeeva-terraform-state"
    region = "us-east-1"
    # key is set dynamically at init time via -backend-config in Jenkins
    # key = "lambda-a/{env}/{region}/terraform.tfstate"
  }
}

provider "aws" {
  region = var.region
}