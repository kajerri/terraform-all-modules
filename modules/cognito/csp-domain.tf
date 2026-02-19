resource "aws_cognito_user_pool_domain" "csp-domain" {
  count        = var.csp_enabled ? 1 : 0
  domain       = var.domain_name
  user_pool_id = aws_cognito_user_pool.csp-userpool[0].id
}