resource "aws_cognito_user_pool_client" "main-client" {
  count = var.main_enabled ? 1 : 0
  name  = var.main_name

  user_pool_id = aws_cognito_user_pool.main-userpool[0].id

  # generate_secret = false

  refresh_token_validity = 1
  access_token_validity  = 60
  id_token_validity      = 60

  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }
  explicit_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  prevent_user_existence_errors = "LEGACY"
  enable_token_revocation       = false

  write_attributes = [
    "address",
    "birthdate",
    "email",
    "family_name",
    "gender",
    "given_name",
    "locale",
    "middle_name",
    "name",
    "nickname",
    "phone_number",
    "picture",
    "preferred_username",
    "profile",
    "updated_at",
    "zoneinfo",
    "website",
    "custom:CompanyName",
    "custom:CustomerAddress",
    "custom:CustomerName",
    "custom:Role",
    "custom:customerId",
    "custom:mstrPassword",
    "custom:AgentId",
    "custom:PlatformId",
    "custom:PlatformName",
    "custom:PlatformNbr",
    "custom:configId"
  ]

  read_attributes = [
    "address",
    "birthdate",
    "email",
    "email_verified",
    "family_name",
    "gender",
    "given_name",
    "locale",
    "middle_name",
    "name",
    "nickname",
    "phone_number",
    "phone_number_verified",
    "picture",
    "preferred_username",
    "profile",
    "updated_at",
    "website",
    "custom:CompanyName",
    "custom:CustomerAddress",
    "custom:CustomerName",
    "custom:Role",
    "custom:customerId",
    "custom:mstrPassword",
    "zoneinfo",
    "custom:AgentId",
    "custom:PlatformId",
    "custom:PlatformName",
    "custom:PlatformNbr",
    "custom:configId"
  ]
}

resource "aws_cognito_user_pool_client" "saml-client" {
  for_each                             = { for saml_provider in var.saml_providers : saml_provider.name => saml_provider }
  name                                 = "saml_client_${each.key}"
  user_pool_id                         = aws_cognito_user_pool.main-userpool[0].id
  allowed_oauth_flows_user_pool_client = true
  allowed_oauth_flows                  = ["code", "implicit"]
  allowed_oauth_scopes                 = ["aws.cognito.signin.user.admin", "email", "openid", "profile"]
  callback_urls                        = each.value.callback_urls #var.callback_urls
  generate_secret                      = true

  supported_identity_providers = [aws_cognito_identity_provider.skpi_saml_idp[each.key].provider_name]

  explicit_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  write_attributes = [
    "address",
    "birthdate",
    "email",
    "family_name",
    "gender",
    "given_name",
    "locale",
    "middle_name",
    "name",
    "nickname",
    "phone_number",
    "picture",
    "preferred_username",
    "profile",
    "updated_at",
    "zoneinfo",
    "website",
    "custom:CompanyName",
    "custom:CustomerAddress",
    "custom:CustomerName",
    "custom:Role",
    "custom:customerId",
    "custom:mstrPassword",
    "custom:AgentId",
    "custom:PlatformId",
    "custom:PlatformName",
    "custom:PlatformNbr",
    "custom:configId",
    "custom:SsoGroup"
  ]

  read_attributes = [
    "address",
    "birthdate",
    "email",
    "email_verified",
    "family_name",
    "gender",
    "given_name",
    "locale",
    "middle_name",
    "name",
    "nickname",
    "phone_number",
    "phone_number_verified",
    "picture",
    "preferred_username",
    "profile",
    "updated_at",
    "website",
    "custom:CompanyName",
    "custom:CustomerAddress",
    "custom:CustomerName",
    "custom:Role",
    "custom:customerId",
    "custom:mstrPassword",
    "zoneinfo",
    "custom:AgentId",
    "custom:PlatformId",
    "custom:PlatformName",
    "custom:PlatformNbr",
    "custom:configId",
    "custom:SsoGroup"
  ]
}
