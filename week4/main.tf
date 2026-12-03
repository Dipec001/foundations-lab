terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = "eu-west-1"
}

module "vpc" {
  source = "./modules/vpc"

  sub_az = ["eu-west-1a", "eu-west-1b"]
}