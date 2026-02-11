# Create a VPC
resource "aws_vpc" "wordpress-vpc" {
  cidr_block = "192.168.0.0/16"

  tags = {
    Name = "wordpress-vpc"
  }
}