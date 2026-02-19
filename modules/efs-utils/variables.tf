variable "vpc_name" {
  type = string
}

data "aws_vpc" "selected" {
  tags = {
    Name = "${var.vpc_name}"
  }
}

variable "subnet_ids" {
  description = "Subnet IDs for Mount Targets"
  type        = list(string)
}

variable "private_cidr_block" {
  type = list(string)
  default = [
    "10.185.2.0/24",
    "10.185.3.0/24",
    "10.185.4.0/24"
  ]
}