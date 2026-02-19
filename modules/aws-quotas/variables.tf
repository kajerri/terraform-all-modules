variable "concurrent_execution" {
  type    = number
  default = "6000"
}

variable "eventbridge_rule" {
  type    = number
  default = "1000"
}

variable "elastic_ips" {
  type    = number
  default = "20"
}

variable "delivery_streams" {
  type    = number
  default = "300"
}

variable "sending_quota" {
  type    = number
  default = "1000000"
}

variable "sending_rate" {
  type    = number
  default = "500"
}


variable "batch_transcription" {
  type    = number
  default = "1000"
}

variable "start_transcription" {
  type    = number
  default = "100"
}

variable "get_transcription" {
  type    = number
  default = "250"
}

variable "security_group_quota" {
  type    = number
  default = 10

}

variable "is_gov_cloud" {
  type    = bool
  default = false
}