resource "aws_db_subnet_group" "mysql-subnet-group" {
  name       = "mysql-subnet-group"
  subnet_ids = values(aws_subnet.private-subnet)[*].id
  tags = {
    Name = "mysql-subnet-group"
  }
}