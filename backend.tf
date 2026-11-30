terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "cumbre-tfstate-615299762808"
    key            = "cumbre-server/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "cumbre-tfstate-lock"
    encrypt        = true
  }
}