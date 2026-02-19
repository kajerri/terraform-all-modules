variable "ses_domain" {
  type = string
}

variable "hosted_zone_id" {
  type = string
}

data "aws_region" "current" {}

variable "ses_enable_frommx" {
  type    = bool
  default = true
}