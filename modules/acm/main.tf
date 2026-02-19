data "aws_caller_identity" "current" {}

resource "aws_acm_certificate" "skpicert" {
  domain_name       = var.domain_name
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    {
      ManagedBy    = "Terraform"
      map-migrated = "d-server-00dejhic9vozyb"
    }
  )
}

resource "aws_route53_record" "validation" {
  for_each = {
    for dvo in aws_acm_certificate.skpicert.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  name            = each.value.name
  type            = each.value.type
  zone_id         = var.hosted_zone_id
  records         = [each.value.record]
  ttl             = var.validation_record_ttl
  allow_overwrite = var.allow_validation_record_overwrite
}

resource "aws_acm_certificate_validation" "skpicert" {
  certificate_arn         = aws_acm_certificate.skpicert.arn
  validation_record_fqdns = [for record in aws_route53_record.validation : record.fqdn]
}