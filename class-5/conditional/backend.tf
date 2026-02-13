terraform {
  backend "s3" {
    bucket = "class-4-terraform-state"
    key    = "terraform.tfstate"
    region = "us-east-1"

    use_lockfile = true
  }
}