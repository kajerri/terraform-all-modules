variable "vpc_name" {
  type = string
}

data "aws_vpc" "selected" {
  tags = {
    Name = "${var.vpc_name}"
  }
}

variable "scanner_cidr_block" {
  type = list(string)
  default = [
    "10.99.81.217/32",
    "10.69.81.217/32", #Nessus Manassas
    "10.68.81.217/32", #Nessus Westminster
  ]
}

variable "scanner_enabled" {
  type    = bool
  default = true
}


variable "scanner_all_sg" {
  description = "scanner_all_sg"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "Scanner-all"
    description = "SecurityGroup for Security Scanner to all ports on an all instance"
  }
}


variable "scanner_rds_sg" {
  description = "scanner_rds_sg"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "Scanner-RDS"
    description = "SecurityGroup for Security Scanner to RDS Postgress"
  }
}


variable "scanner_redshift_sg" {
  description = "scanner_redshift_sg"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "Scanner-Redshift"
    description = "SecurityGroup for Security Scanner to connect to Redshift"
  }
}