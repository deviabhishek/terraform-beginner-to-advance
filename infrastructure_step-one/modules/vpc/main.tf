
# --------------------------------------------------
# AWS VPC Module
# --------------------------------------------------

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  # VPC Configuration
  name = "${var.project_name}-${var.env}-vpc"
  cidr = var.vpc_cidr

  # Availability Zones
  azs = [
    "${var.region}a",
    "${var.region}b"
  ]

  # Public, Private and Database Subnets
  public_subnets   = var.public_subnet_cidrs
  private_subnets  = var.private_subnet_cidrs
  database_subnets = var.database_subnet_cidrs

  # NAT Gateway Configuration
  enable_nat_gateway = true
  single_nat_gateway = true

  # DNS Configuration
  enable_dns_hostnames = true
  enable_dns_support   = true

  # Database Subnet Group
  create_database_subnet_group = true

  # Public Subnet Tags
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  # Private Subnet Tags
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"

    "kubernetes.io/cluster/${var.project_name}-${var.env}-cluster" = "owned"
  }

  # Common Resource Tags
  tags = {
    Project     = var.project_name
    Environment = var.env
    ManagedBy   = "Terraform"
  }
}
