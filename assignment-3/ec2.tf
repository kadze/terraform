resource "aws_instance" "wordpress-ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.wordpress-sg.id]
  key_name = aws_key_pair.ssh-key.key_name
  subnet_id = aws_subnet.public-subnet-1

  tags = {
    Name = "wordpress-ec2"
  }
}