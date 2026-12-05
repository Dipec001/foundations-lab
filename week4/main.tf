terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }

  backend "s3" {
    bucket = "terraform-state-bkt-719976660548" 
    key    = "week4/vpc/terraform.tfstate"
    region = "eu-west-1"

    use_lockfile = true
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