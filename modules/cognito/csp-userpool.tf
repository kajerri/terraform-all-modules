resource "aws_cognito_user_pool" "csp-userpool" {
  count                      = var.csp_enabled ? 1 : 0
  name                       = var.csp_name
  username_attributes        = ["email"]
  auto_verified_attributes   = ["email"]
  sms_authentication_message = "Your authentication code is {####}. "
  username_configuration {
    case_sensitive = false
  }
  password_policy {
    minimum_length                   = 8
    require_lowercase                = true
    require_numbers                  = true
    require_symbols                  = true
    require_uppercase                = true
    temporary_password_validity_days = 7
  }
  admin_create_user_config {
    allow_admin_create_user_only = false
    invite_message_template {
      email_subject = "Your temporary password"
      email_message = "Your username is {username} and temporary password is {####}."
      sms_message   = "Your username is {username} and temporary password is {####}."
    }
  }
  mfa_configuration = var.csp_mfa_configuration
  dynamic "software_token_mfa_configuration" {
    for_each = var.csp_mfa_software_token_enabled ? [var.csp_mfa_software_token_enabled] : []
    content {
      enabled = true
    }
  }
  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }
  # user_pool_add_ons {
  #   advanced_security_mode = "OFF"
  # }
  email_configuration {
    from_email_address     = var.csp_email
    reply_to_email_address = ""
    email_sending_account  = "DEVELOPER"
    source_arn             = var.csp_email_source_arn
  }
  verification_message_template {
    default_email_option  = "CONFIRM_WITH_LINK"
    email_subject_by_link = "SuccessKPI: Your verification link"
    email_message_by_link = "Please click the link below to verify your email address. {##Verify Email##}"
  }
  schema {
    name                     = "email"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true # false for "sub"
    required                 = true # true for "sub"
    string_attribute_constraints {  # if it is a string
      min_length = 0                # 10 for "birthdate"
      max_length = 2048             # 10 for "birthdate"
    }
  }
  schema {
    name                     = "cspUserId"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 100               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "cspAdminUserId"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 100               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "roleId"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 100               # 10 for "birthdate"
    }
  }
  tags = {
    ManagedBy    = "Terraform"
    Purpose      = "Admin Portal"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}
