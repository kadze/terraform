resource "aws_s3_bucket" "example" {
  bucket = "andrii-25c"

  tags = {
    Name    = "andrii-25c"
  }
}

provider "aws" {
  region = "us-east-1"
}

