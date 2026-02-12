variable "allowed_ports" {
  type = map(number)

  default = {
    http  = 80
    https = 443
    ssh   = 22
  }
}

variable "my_ip_cidr" {
  type    = string
  default = "172.59.189.195/32"
}