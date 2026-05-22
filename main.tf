terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"

  default_tags {
    tags = {
      Project     = "AlpinePulse-HelloWorld"
      Environment = "Learning"
      ManagedBy   = "Terraform"
    }
  }
}

data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

output "connected_aws_account_id" {
  description = "AWS-Konto, mit dem Terraform verbunden ist."
  value       = data.aws_caller_identity.current.account_id
}

output "connected_aws_identity_arn" {
  description = "AWS-Identitaet, die Terraform verwendet."
  value       = data.aws_caller_identity.current.arn
}

output "region" {
  description = "AWS-Region des Projekts."
  value       = data.aws_region.current.region
}