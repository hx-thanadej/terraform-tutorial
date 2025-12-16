terraform {
  backend "s3" {
    bucket  = "hx-event-terraform"
    key     = ".terraform.tfstate"
    region  = "ap-southeast-1"
    encrypt = true
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
