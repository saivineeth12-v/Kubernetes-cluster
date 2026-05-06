terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.5.0"
}

provider "aws" {
  region = "ap-south-1"
  access_key = "Add your access key"
  secret_key = "Update your secret key"
}

terraform {
  backend "s3" {
    bucket         = "saibucket1234512312"   # S3 bucket name
    key            = "terraform.tfstate"   # path inside bucket
    region         = "ap-south-1"
//    dynamodb_table = "terraform-lock-table"        # for state locking
    encrypt        = true
  }
}