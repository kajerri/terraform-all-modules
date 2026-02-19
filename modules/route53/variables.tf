variable "is_gov_cloud" {
  type    = bool
  default = false

}

variable "domain_name" {
  type        = string
  description = "The name of the hosted zone."
}