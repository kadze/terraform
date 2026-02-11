variable cidr_block_vpc {
  #default = "10.10.0.0/16"     will assign it from .auto.tfvars
  type = string
}

variable cidr_block_subnet1 {
  type = string
}