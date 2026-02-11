variable ami_id {
    default = "ami-0532be01f26a3de55"
    type = string
}

variable instance_type {
    default = "t3.micro"
    type = string
}

variable ssh_port {
    #default = 22 - in variables.auto
    type = number
}
