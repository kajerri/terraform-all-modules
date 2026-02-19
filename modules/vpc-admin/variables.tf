variable "vpc" {
  description = "SKPI Admin VPC"
  type = object({
    description = string
    cidr        = string
    name        = string
  })
  default = {
    description = "SKPI admin VPC"
    cidr        = "10.185.16.0/21"
    name        = "SKPI Admin VPC"
  }
}

variable "rt-public-01" {
  type = object({
    aviatrix-enable = bool
    transitgw-id    = string
  })
  default = {
    aviatrix-enable = false
    transitgw-id    = ""
  }
}

variable "rt-public-02" {
  type = object({
    aviatrix-enable = bool
    transitgw-id    = string
  })
  default = {
    aviatrix-enable = false
    transitgw-id    = ""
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
    cidr = "10.185.16.0/24"
    name = "admin-pub-1a"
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
    cidr = "10.185.17.0/24"
    name = "admin-pub-1b"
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
    cidr = "10.185.18.0/24"
    name = "admin-pri-1a"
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
    cidr = "10.185.19.0/24"
    name = "admin-pri-1b"
    az   = "us-east-1b"
  }

}