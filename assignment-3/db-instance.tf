resource "aws_db_instance" "mysql" {
  allocated_storage    = 20
  db_name              = "myDB_mysql"
  engine               = "mysql"
  engine_version       = "8.4.7"
  instance_class       = "db.t3.micro"
  username             = "admin"
  password             = "adminadmin"
  skip_final_snapshot  = true

  storage_type         = "gp3"
  db_subnet_group_name = aws_db_subnet_group.mysql-subnet-group.name
  vpc_security_group_ids = [aws_security_group.rds-sg.id]

  tags = {
    Name = "mysql"
  }
}