resource "aws_security_group" "wordpress-sg" {
  name        = "wordpress-sg"
  description = "Allow SSH, HTTP, HTTPS inbound traffic"
  vpc_id      = aws_vpc.wordpress-vpc.id

  tags = {
    Name = "wordpress-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.wordpress-sg.id

  description = "Allow HTTP"
  ip_protocol = "tcp"
  from_port   = var.allowed_ports.http
  to_port     = var.allowed_ports.http

  cidr_ipv4 = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.wordpress-sg.id

  description = "Allow HTTPS"
  ip_protocol = "tcp"
  from_port   = var.allowed_ports.https
  to_port     = var.allowed_ports.https

  cidr_ipv4 = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.wordpress-sg.id

  description = "Allow SSH from my IP"
  ip_protocol = "tcp"
  from_port   = var.allowed_ports.ssh
  to_port     = var.allowed_ports.ssh

  cidr_ipv4 = var.my_ip_cidr
}