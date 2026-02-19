terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket         = "<your_bucket_name>"
    key            = "network/terraform.tfstate"
    region         = "us-east-1"
    use_lockfile = true
    dynamodb_table = "<your_db_name>"
    encrypt        = true
  }
}

provider "aws" {
  region     = "us-east-1"
}