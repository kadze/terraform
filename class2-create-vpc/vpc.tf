resource "aws_vpc" "class-2-vpc" {
    cidr_block       = var.cidr_block_vpc
    
    tags = {
        Name = "class-2-vpc"
    }
}

resource "aws_subnet" "class-2-subnet1" {
  vpc_id     = aws_vpc.class-2-vpc.id
  cidr_block = var.cidr_block_subnet1

  tags = {
    Name = "class-2-subnet1"
  }
}