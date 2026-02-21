################################################################################
# Dev Environment — AD Data Platform
################################################################################

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "ad-platform-terraform-state"
    key    = "dev/terraform.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  project_name = "ad-platform"
  environment  = "dev"
  tags = {
    Project     = "autonomous-driving-data-platform"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

module "s3" {
  source       = "../../modules/s3"
  project_name = local.project_name
  environment  = local.environment
  tags         = local.tags
}

module "dynamodb" {
  source       = "../../modules/dynamodb"
  project_name = local.project_name
  tags         = local.tags
}

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

output "s3_raw_bucket" { value = module.s3.raw_bucket_name }
output "s3_processed_bucket" { value = module.s3.processed_bucket_name }
output "dynamodb_datasets_table" { value = module.dynamodb.datasets_table_name }
