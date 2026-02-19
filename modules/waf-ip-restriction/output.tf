output "web_acl_arn" {
  value = aws_wafv2_web_acl.inbound_acl.arn
}
