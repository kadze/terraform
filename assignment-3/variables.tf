variable allowed_ports {
  type = map(number)

  default = {
    http  = 80
    https = 443
    ssh   = 22
    MySQL = 3306
  }
}

variable my_ip_cidr {
  type    = string
  default = "172.59.189.195/32"
}

variable public_key {
  type = string
  default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPptT3bqt5fFI9Bz1XHDfhZVgJKm1LqHekTMynzDmMTB andriishevtsov@Andriis-MacBook-Pro-2.local"
}

variable ami_id {
  type = string
  default = "ami-0c1fe732b5494dc14"
}

  
variable instance_type {
  type = string
  default = "t3.micro"
}