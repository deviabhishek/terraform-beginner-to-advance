terraform {
  backend "s3" {
    bucket       = "my-devops-lab-infra-2026" # Replace with your S3 bucket name
    key          = "envs/dev/terraform.tfstate"
    region       = "ap-southeast-2" # Replace with your S3 bucket region
    encrypt      = true
    use_lockfile = true # S3 native locking (Terraform >= 1.11)
  }
}