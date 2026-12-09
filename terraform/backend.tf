terraform {
  backend "s3" {
    bucket       = "two-tier-terraform-state-devmark"
    key          = "development/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}