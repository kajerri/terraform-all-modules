resource "aws_route53_zone" "successkpinet" {
  count = var.is_gov_cloud ? 0 : 1
  name  = var.domain_name

  tags = {
    "Name"       = var.domain_name
    "ManagedBy"  = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
  lifecycle {
    create_before_destroy = true
  }
}