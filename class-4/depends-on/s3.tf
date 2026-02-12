resource "aws_s3_bucket" "example" {
  bucket = "my-tf-test-bucket"
  depends_on = [ aws_security_group.allow_tls]
}