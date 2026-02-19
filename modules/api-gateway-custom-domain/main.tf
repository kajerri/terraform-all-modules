resource "aws_api_gateway_domain_name" "apgcusdomain" {
  certificate_arn = var.certificate_arn
  domain_name     = "api.${var.domain_name}"
}