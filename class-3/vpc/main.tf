module "vpc" {
  source = "../vpc-module"
  cidr_block = "192.168.0.0/16"
  vpc_name = "class-25C"
  subnet_cidr = "192.168.100.0/24"
  subnet_name = "subnet-1"
}

output "root_module_vpc_id" {
  value = module.vpc.vpc_id
}

output "root_module_subnet_id" {
  value = module.vpc.subnet_id
}