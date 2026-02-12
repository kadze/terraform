module "vpc" {
  source = "../vpc-module"

  cidr_block = "10.20.0.0/16"
  vpc_name = "cross-module-reference-vpc"
  subnet_cidr = "10.20.1.0/24"
  subnet_name = "cross-module-reference-subnet"
}

module "ec2" {
  source = "../ec2-module"
  ami_id = "ami-0c1fe732b5494dc14"
  instance_type = "t3.micro"
  subnet_id = module.vpc.subnet_id
}