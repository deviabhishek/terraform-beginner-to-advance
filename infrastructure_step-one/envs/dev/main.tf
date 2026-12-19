
# --------------------------------------------------
# ZenPharma Development Environment
# Managed through GitHub Actions CI/CD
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

# --------------------------------------------------
# EKS Module
# --------------------------------------------------

module "eks" {
  source = "../../modules/eks"

  project            = local.project
  env                = local.env
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = module.vpc.private_subnets
  kubernetes_version = "1.33"

  instance_types = ["t3.small"]

  min_size     = 1
  max_size     = 4
  desired_size = 3
}

# --------------------------------------------------
# RDS Module
# --------------------------------------------------

module "rds" {
  source = "../../modules/rds"

  project = local.project
  env     = local.env

  username = "pharmaadmin"
  password = var.db_password

  vpc_id                     = module.vpc.vpc_id
  db_subnet_group_name       = module.vpc.database_subnet_group_name
  eks_node_security_group_id = module.eks.node_security_group_id
}

# --------------------------------------------------
# ECR Module
# --------------------------------------------------

module "ecr" {
  source = "../../modules/ecr"

  project = local.project
  env     = local.env

  repositories = [
    "api-gateway",
    "auth-service",
    "drug-catalog-service",
    "inventory-service",
    "manufacturing-service",
    "notification-service",
    "pharma-ui",
    "supplier-service",
    "qc-service",
  ]
}

# --------------------------------------------------
# IAM Module
# --------------------------------------------------

module "iam" {
  source = "../../modules/iam"

  project = local.project
  env     = local.env

  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.cluster_oidc_issuer_url

  aws_account_id = data.aws_caller_identity.current.account_id
  github_org     = var.github_org
}

# --------------------------------------------------
# Secrets Manager Module
# --------------------------------------------------

module "secrets_manager" {
  source = "../../modules/secrete-manager"

  project = local.project
  env     = local.env

  db_username = "pharmaadmin"
  db_password = var.db_password
  db_host     = module.rds.db_instance_address

  jwt_secret = var.jwt_secret
}
