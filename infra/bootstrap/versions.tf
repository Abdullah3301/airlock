terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }

  # Local state on purpose: this stack creates the S3 bucket that the app
  # stack keeps its state in. Run it once from your laptop, never from CI.
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      project    = "airlock"
      managed-by = "terraform"
    }
  }
}
