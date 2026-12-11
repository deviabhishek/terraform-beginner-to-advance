# --------------------------------------------------
# ZenPharma Development Environment
# --------------------------------------------------

locals {
  project = var.project_name
  env     = var.env
  region  = var.region
}

# Get current AWS account information
data "aws_caller_identity" "current" {}

# --------------------------------------------------
# VPC Module
# --------------------------------------------------

module "vpc" {
  source = "../../modules/vpc"

  project_name = local.project
  env          = local.env
  region       = local.region

  vpc_cidr              = var.vpc_cidr
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  database_subnet_cidrs = var.database_subnet_cidrs
}