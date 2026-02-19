variable "accepter-vpc" {
  description = "The VPC ID of the accepter vpc"
  type        = string
  default     = "vpc-0e0a4137a535102d1"
}

variable "tag-name" {
  description = "Name of the peering connection"
  type        = string
  default     = "Corp-vpc to SKPI-Prod-Lhr2"
}

variable "vpc-name" {
  description = "Name of the VPC"
  type        = string
}