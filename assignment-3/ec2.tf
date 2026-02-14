resource "aws_instance" "wordpress-ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.wordpress-sg.id]
  key_name = aws_key_pair.ssh-key.key_name
  subnet_id = aws_subnet.public-subnet-1.id

  tags = {
    Name = "wordpress-ec2"
  }

  # Script for the Wordpress install
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras enable php8.0
              yum install -y httpd php php-mysqlnd wget unzip
              systemctl start httpd
              systemctl enable httpd

              cd /var/www/html
              wget https://wordpress.org/latest.zip
              unzip latest.zip
              cp -r wordpress/* .
              chown -R apache:apache /var/www/html
              chmod -R 755 /var/www/html
              EOF
}