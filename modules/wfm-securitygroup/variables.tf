variable "vpc_name" {
  type = string
}

data "aws_vpc" "selected" {
  tags = {
    Name = "${var.vpc_name}"
  }
}

variable "sg" {
  description = "WFM-Glue-SG"
  type = object({
    name        = string
    description = string
  })
  default = {
    name        = "wfm-glue-sg"
    description = "wfm-glue-sg"
  }
}

variable "wfm_glue_enabled" {
  type    = bool
  default = false
}