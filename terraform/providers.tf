# Terraform settings, S3 backend and AWS provider.

terraform {
  required_version = "~>1.16"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"
    }
  }
  backend "s3" {
    bucket       = "tfstate-649473075374-eu-central-1-an"
    key          = "game-analytics/prod/terraform.tfstate"
    region       = "eu-central-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "eu-central-1"
}

# Account the provider runs in. Used in hand-built ARNs and policy conditions.
data "aws_caller_identity" "current" {}
