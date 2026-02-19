resource "aws_cognito_user_pool" "main-userpool" {
  count                    = var.main_enabled ? 1 : 0
  name                     = var.main_name
  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]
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
  mfa_configuration = var.main_mfa_configuration
  dynamic "software_token_mfa_configuration" {
    for_each = var.main_mfa_software_token_enabled ? [var.main_mfa_software_token_enabled] : []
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
    from_email_address     = var.main_email
    reply_to_email_address = ""
    email_sending_account  = "DEVELOPER"
    source_arn             = var.main_email_source_arn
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
    name                     = "CustomerName"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 256               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "CustomerAddress"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 256               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "CompanyName"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 256               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "Role"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 256               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "customerId"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 256               # 10 for "birthdate"
    }
  }
  schema {
    name                     = "mstrPassword"
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true  # false for "sub"
    required                 = false # true for "sub"
    string_attribute_constraints {   # if it is a string
      min_length = var.min_value     # 10 for "birthdate"
      max_length = 256               # 10 for "birthdate"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "AgentId"
    required                 = false
    string_attribute_constraints {
      max_length = "256"
      min_length = "1"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "PlatformId"
    required                 = false
    string_attribute_constraints {
      max_length = "256"
      min_length = "1"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "PlatformName"
    required                 = false
    string_attribute_constraints {
      max_length = "256"
      min_length = "1"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "PlatformNbr"
    required                 = false
    string_attribute_constraints {
      max_length = "256"
      min_length = "1"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "configId"
    required                 = false
    string_attribute_constraints {
      max_length = "256"
      min_length = "1"
    }
  }

  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "SsoGroup"
    required                 = false
    string_attribute_constraints {
      max_length = var.skpi_prefix == "skpi-qa-iad1" ? "256" : "2048"
      min_length = var.skpi_prefix == "skpi-qa-iad1" ? "0" : "1"
    }
  }
  lambda_config {
    post_authentication  = "arn:${data.aws_partition.current.partition}:lambda:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:function:${var.skpi_prefix}-postAuthenticationAzureAd"
    post_confirmation    = "arn:${data.aws_partition.current.partition}:lambda:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:function:${var.skpi_prefix}-postConformationAzureAd"
    pre_sign_up          = "arn:${data.aws_partition.current.partition}:lambda:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:function:${var.skpi_prefix}-preSignUpTrigger"
    pre_token_generation = "arn:${data.aws_partition.current.partition}:lambda:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:function:cognitoPretokenGenerator"
  }
}

resource "aws_cognito_identity_provider" "skpi_saml_idp" {
  for_each      = { for saml_provider in var.saml_providers : saml_provider.name => saml_provider }
  provider_name = each.key
  provider_type = "SAML"
  provider_details = {
    "MetadataFile" = file("${path.module}/saml/${each.key}.xml")
    # "SSOURL"       = var.idp_sso_url
    # "SignoutURL"   = var.idp_logout_url
    # "SigningCert" = file("${path.module}/saml/${each.key}.cer")
  }
  attribute_mapping = {
    email                 = each.value.email_attribute         # "http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress"
    "custom:CustomerName" = each.value.customer_name_atrribute # "http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name"
    phone_number          = each.value.phone_number_atrribute
    "custom:SsoGroup"     = each.value.group_attribute
  }
  user_pool_id = aws_cognito_user_pool.main-userpool[0].id

}
