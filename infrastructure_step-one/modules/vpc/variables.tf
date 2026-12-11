# --------------------------------------------------
# Project Configuration
# --------------------------------------------------

variable "project_name" {
  description = "The name of the project"
  type        = string
}

# --------------------------------------------------
# Environment Configuration
# --------------------------------------------------

variable "env" {
  description = "Environment name (dev, staging, prod)"
  type        = string
}

# --------------------------------------------------
# AWS Region Configuration
# --------------------------------------------------

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-2"
}

# --------------------------------------------------
# VPC Configuration
# --------------------------------------------------

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# --------------------------------------------------
# Public Subnet Configuration
# --------------------------------------------------

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

# --------------------------------------------------
# Private Subnet Configuration
# --------------------------------------------------

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

# --------------------------------------------------
# Database Subnet Configuration
# --------------------------------------------------

variable "database_subnet_cidrs" {
  description = "List of CIDR blocks for database subnets"
  type        = list(string)
}
