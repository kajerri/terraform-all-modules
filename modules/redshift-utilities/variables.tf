variable "developer-deploy_sso_role" {
  description = "sso group permission developper-deploy user"
  type = object({
    name = string
  })
  default = {
    #    name        = "AWSReservedSSO_Developer-deploy_88713c742b955b96"
    name = "default"
  }
}

variable "operation-admin_sso_role" {
  description = "sso group permission for operation-admin user"
  type = object({
    name = string
  })
  default = {
    #    name        = "AWSReservedSSO_Operations-Admin_9b2cf49289b52e01"
    name = "default"

  }
}

variable "mstr-admin_sso_role" {
  description = "sso group permission for mstr-admin user"
  type = object({
    name = string
  })
  default = {
    #    name        = "AWSReservedSSO_MSTR-Admin_ff8efab5898a4ce6"
    name = "default"
  }
}