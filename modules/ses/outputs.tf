output "domain_identity_arn" {
  value       = join("", aws_ses_domain_identity.successkpi_net.*.arn)
  description = "ARN of the SES domain identity."
}

# output "email_identity_arn" {
#   value       = join("", aws_ses_email_identity.nonreply_successkpi_net.*.arn)
#   description = "ARN of the SES email domain identity."
# }