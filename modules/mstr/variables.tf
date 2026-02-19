variable "vpc_name" {
  type = string
}

data "aws_vpc" "selected" {
  tags = {
    Name = "${var.vpc_name}"
  }
}

variable "workspace_cidr_block" {
  type = list(string)
  default = [
    "192.168.1.0/24",
    "192.168.3.0/24"
  ]
}

variable "workspaces_enabled" {
  type    = bool
  default = true
}

variable "RDSInstanceSG" {
  description = "RDSInstanceSG"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "mstr-RDSInstanceSG"
    description = "SecurityGroup for Customer Relational Databases"
  }
}

variable "PlatformInstanceSG" {
  description = "latformInstanceSG"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "mstr-PlatformInstanceSG"
    description = "SecurityGroup for Linux Intelligence/Web Servers"
  }
}

variable "PlatformELBSGCustomer" {
  description = "PlatformELBSGCustomer"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "mstr-PlatformELBSGCustomer"
    description = "Basic EC2 Security Group for Customer environments"
  }
}

variable "EFSSecurityGroup" {
  description = "EFSSecurityGroup"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "mstr-EFSSecurtyGroup"
    description = "SecurityGroupforTheEFSFileSystem"
  }
}

variable "workspacesSG" {
  description = "workspacesSG"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "Workspaces-MSTR"
    description = "SecurityGroup for MSTR Developer and Tomcat"
  }
}

variable "workspacesRDSSG" {
  description = "workspacesRDSSG"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "Workspaces-RDS"
    description = "SecurityGroup for MSTR Developer to RDS Postgress"
  }
}
