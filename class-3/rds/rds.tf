resource "aws_db_instance" "class-3-db_terraform" {
  allocated_storage    = var.allocated_storage
  db_name              = "class3db"
  engine               = var.engine
  engine_version       = var.engine_version
  instance_class       = var.instance_class
  username             = "foo"
  password             = "foobarbaz"
  #parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true

  tags = {
    Name = "class-3-db_terraform"
  }
}
