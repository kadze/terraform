output "vpc_id" {
  value = aws_vpc.class-2-vpc.id
}

output "cidr_block" {
    value = aws_vpc.class-2-vpc.cidr_block
}

output "subnet_id" {
  value = aws_subnet.class-2-subnet1.id
}

output "subnet_arn" {
  value = aws_subnet.class-2-subnet1.arn
}