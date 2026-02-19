
variable "es_cidr_blocks" {
  type = list(string)
  default = [
    "50.0.0.0/16"
  ]
}

variable "es_subnets" {
  type = list(string)
  default = [
    "subnet-00329cf3fb89e058d",
    "subnet-034069a9e53ff8d4e"
  ]
}

variable "workspaces_enabled" {
  type    = bool
  default = true
}

variable "workspace_cidr_block" {
  type = list(string)
  default = [
    "192.168.1.0/24",
    "192.168.2.0/24",
    "192.168.3.0/24",
    "192.168.4.0/24"
  ]
}

variable "es" {
  description = "ElasticSearch"
  type = object({
    availability_zone_count  = number
    instance_count           = number
    dedicated_master_count   = number
    node_instance_type       = string
    dedicated_master_type    = string
    volume_size              = number
    volume_type              = string
    domain_tag               = string
    kms_key_id               = string
    domain_name              = string
    vpc_name                 = string
    zone_awareness_enabled   = bool
    dedicated_master_enabled = bool
    elasticsearch_version    = string
  })
  default = {
    availability_zone_count  = 2
    instance_count           = 2
    dedicated_master_count   = 3
    node_instance_type       = "r6g.xlarge.elasticsearch"
    dedicated_master_type    = "r6g.large.elasticsearch"
    volume_size              = 100
    volume_type              = "gp2"
    domain_tag               = "DEV ES"
    kms_key_id               = "e5985f32-b0e7-4b73-98b6-a32da328164b"
    domain_name              = "skpi-es-skpi-dev-iad1"
    vpc_name                 = "connect"
    zone_awareness_enabled   = true
    dedicated_master_enabled = true
    elasticsearch_version    = "OpenSearch_1.2"
  }
}

variable "es_auditlogs" {
  type    = bool
  default = false
}