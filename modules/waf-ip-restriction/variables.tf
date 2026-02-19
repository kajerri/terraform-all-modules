variable "web_acl_name" {
  type        = string
  description = "Name of the Web ACL"
  default     = "skpi-web-acl"
}

variable "waf_association_resource_arn" {
  type    = string
  default = ""
}
