#public subnets
resource "aws_subnet" "public-subnet-1" {
  vpc_id                  = aws_vpc.wordpress-vpc.id
  cidr_block              = "192.168.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-1a"

  tags = {
    Name = "public-subnet-1"
  }
}

resource "aws_subnet" "public-subnet-2" {
  vpc_id                  = aws_vpc.wordpress-vpc.id
  cidr_block              = "192.168.2.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-1b"

  tags = {
    Name = "public-subnet-2"
  }
}

resource "aws_subnet" "public-subnet-3" {
  vpc_id                  = aws_vpc.wordpress-vpc.id
  cidr_block              = "192.168.3.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-1c"

  tags = {
    Name = "public-subnet-3"
  }
}

#Private subnets
locals {
  subnets = {
    private-subnet-1 = {
      cidr = "192.168.4.0/24"
      az   = "us-east-1a"
    }
    private-subnet-2 = {
      cidr = "192.168.5.0/24"
      az   = "us-east-1b"
    }

    private-subnet-3 = {
      cidr = "192.168.6.0/24"
      az   = "us-east-1c"
    }
  }
}

resource "aws_subnet" "private-subnet" {
  for_each = local.subnets

  vpc_id            = aws_vpc.wordpress-vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az

  tags = {
    Name = each.key
  }
}

#route table associations
resource "aws_route_table_association" "public-subnet-1-rt-association" {
  subnet_id      = aws_subnet.public-subnet-1.id
  route_table_id = aws_route_table.wordpess-rt.id
}

resource "aws_route_table_association" "public-subnet-2-rt-association" {
  subnet_id      = aws_subnet.public-subnet-2.id
  route_table_id = aws_route_table.wordpess-rt.id
}

resource "aws_route_table_association" "public-subnet-3-rt-association" {
  subnet_id      = aws_subnet.public-subnet-3.id
  route_table_id = aws_route_table.wordpess-rt.id
}