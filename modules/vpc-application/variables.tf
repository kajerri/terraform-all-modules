variable "vpc" {
  description = "SKPI Application VPC"
  type = object({
    description = string
    cidr        = string
    name        = string
  })
  default = {
    description = "SKPI Application VPC"
    cidr        = "10.185.0.0/20"
    name        = "SKPI Application VPC"
  }
}

variable "s3-endpoint-enable" {
  type    = bool
  default = false
}
variable "dynamodb-endpoint-enable" {
  type    = bool
  default = false
}

variable "kinesis-endpoint-enable" {
  type    = bool
  default = true
}

variable "vpc_secondary_range" {
  description = "SKPI Application Secondary subnet"
  type = object({
    cidr    = string
    enabled = bool
  })
  default = {
    cidr    = ""
    enabled = false
  }
}

variable "rt-private-01" {
  type = object({
    aviatrix-enable = bool
    transitgw-id    = string
  })
  default = {
    aviatrix-enable = false
    transitgw-id    = ""
  }
}

variable "rt-private-02" {
  type = object({
    aviatrix-enable = bool
    transitgw-id    = string
  })
  default = {
    aviatrix-enable = false
    transitgw-id    = ""
  }
}


variable "pubsubnet1" {
  type = object({
    cidr = string
    name = string
    az   = string
  })
  default = {
    cidr = "10.185.0.0/24"
    name = "app-pub-1a"
    az   = "us-east-1a"
  }
}


variable "pubsubnet2" {
  type = object({
    cidr = string
    name = string
    az   = string
  })
  default = {
    cidr = "10.185.1.0/24"
    name = "app-pub-1b"
    az   = "us-east-1b"
  }
}


variable "prisubnet1" {
  type = object({
    cidr = string
    name = string
    az   = string
  })
  default = {
    cidr = "10.185.2.0/24"
    name = "app-pri-1a"
    az   = "us-east-1a"
  }

}

variable "prisubnet2" {
  type = object({
    cidr = string
    name = string
    az   = string
  })
  default = {
    cidr = "10.185.3.0/24"
    name = "app-pri-1b"
    az   = "us-east-1b"

  }
}

variable "prisubnet3" {
  type = object({
    cidr = string
    name = string
    az   = string
  })
  default = {
    cidr = "10.185.4.0/24"
    name = "app-pri-1c"
    az   = "us-east-1c"
  }
}

variable "prisubnet4" {
  type = object({
    cidr = string
    name = string
    az   = string
  })
  default = {
    cidr = "10.185.5.0/24"
    name = "app-pri-1d"
    az   = "us-east-1d"
  }
}

variable "kinesis_ingress_cidr_block" {
  type = list(string)
  default = [
    "0.0.0.0/0"
  ]
}

variable "enabled_interface_endpoint_services" {
  type    = list(string)
  default = []

}