data "aws_caller_identity" "current" {}
data "aws_region" "current" {}
data "aws_partition" "current" {}

variable "skpi_prefix" {
  type = string
}
variable "csp_name" {
  type = string
}

variable "csp_email" {
  type = string
}

variable "csp_email_source_arn" {
  type = string
}

variable "csp_enabled" {
  type    = bool
  default = false
}

variable "csp_mfa_configuration" {
  type    = string
  default = "OFF"
}

variable "csp_mfa_software_token_enabled" {
  type    = bool
  default = false
}

variable "main_name" {
  type = string
}

variable "main_email" {
  type = string
}

variable "main_email_source_arn" {
  type = string
}

variable "main_enabled" {
  type    = bool
  default = false
}

variable "main_mfa_configuration" {
  type    = string
  default = "OFF"
}

variable "main_mfa_software_token_enabled" {
  type    = bool
  default = false
}

variable "main_domain_name" {
  type = string
}

variable "domain_name" {
  type = string
}

variable "min_value" {
  type    = number
  default = 0
}

variable "saml_providers" {
  type = list(object({
    name                    = string
    email_attribute         = string
    customer_name_atrribute = string
    group_attribute         = string
    phone_number_atrribute  = string
    callback_urls           = list(string)
    })
  )
  default = []
}

# variable "callback_urls" {
#   type = list(string)
# }
