#HTTP, HTTPS, SSH security group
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

resource "aws_vpc_security_group_egress_rule" "anywhere" {
  security_group_id = aws_security_group.wordpress-sg.id

  description = "Allow all outbound traffic"
  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}

#RDS security group
resource "aws_security_group" "rds-sg" {
  name        = "rds-sg"
  description = "Allow MySQL inbound traffic from wordpress-sg"
  vpc_id      = aws_vpc.wordpress-vpc.id

  tags = {
    Name = "rds-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "rds" {
  security_group_id = aws_security_group.rds-sg.id

  description = "Allow MySQL from wordpress-sg"
  ip_protocol = "tcp"
  from_port   = var.allowed_ports.MySQL
  to_port     = var.allowed_ports.MySQL
  referenced_security_group_id = aws_security_group.wordpress-sg.id
}