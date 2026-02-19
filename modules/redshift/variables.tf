variable "vpc_name" {
  type = string
}

data "aws_vpc" "selected" {
  tags = {
    Name = "${var.vpc_name}"
  }
}

variable "workspaces_enabled" {
  type    = bool
  default = true
}

variable "sg" {
  description = "RDSInstanceSG"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "redshift-sg"
    description = "redshift-sg"
  }
}

variable "workspace_cidr_block" {
  type = list(string)
  default = [
    "192.168.1.0/24",
    "192.168.2.0/24",
    "192.168.3.0/24",
    "192.168.4.0/24"
  ]
}

variable "web_cidr_block" {
  type = list(string)
  default = [
    "10.185.0.0/24",
    "10.185.1.0/24"
  ]
}

variable "private_cidr_block" {
  type = list(string)
  default = [
    "10.185.2.0/24",
    "10.185.3.0/24",
    "10.185.4.0/24"
  ]
}