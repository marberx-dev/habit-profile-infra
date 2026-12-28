terraform {
  required_version = ">= 1.6.0"

  backend "s3" {
    bucket       = "marberx-terraform-state"
    key          = "habit-profile-infra/terraform.tfstate"
    region       = "ap-south-2"
    use_lockfile = true
    encrypt      = true
  }
}
