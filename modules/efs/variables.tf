variable "creation_token" {
  description = "A unique name (a maximum of 64 characters are allowed) used as reference when creating the EFS"
  type        = string
  default     = "spaczz"
}

variable "subnet_ids" {
  description = "Subnet IDs for Mount Targets"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security Group ID"
  type        = string
}

variable "throughput_mode" {
  type    = string
  default = "bursting"
}

variable "throughput_in_mbps" {
  type    = string
  default = "0"
}
