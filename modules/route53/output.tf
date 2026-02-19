output "zone_id" {
  #   value       = aws_route53_zone.successkpinet[0].zone_id
  value       = join("", aws_route53_zone.successkpinet.*.zone_id)
  description = "The hosted zone id"
}