resource "aws_cognito_user_pool_domain" "main-domain" {
  count        = var.main_enabled ? 1 : 0
  domain       = var.main_domain_name
  user_pool_id = aws_cognito_user_pool.main-userpool[0].id
}