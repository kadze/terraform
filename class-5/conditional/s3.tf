resource "aws_s3_bucket" "example" {
  count = var.create-bucket ? 1 : 0
  bucket = "andrii-25c"

  tags = {
    Name    = "andrii-25c"
  }
}

variable create-bucket {
  type = bool
  default = true
}