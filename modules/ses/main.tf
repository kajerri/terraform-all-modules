resource "aws_ses_domain_identity" "successkpi_net" {
  domain = var.ses_domain # "uk1.successkpi.net"
}

resource "aws_ses_domain_dkim" "successkpi_net" {
  domain = aws_ses_domain_identity.successkpi_net.domain
}

# resource "aws_ses_email_identity" "nonreply_successkpi_net" {
#   email = "noreply@${var.ses_domain}" # "noreply@uk1.successkpi.net"
# }

resource "aws_route53_record" "route_53_root_txt" {
  zone_id = var.hosted_zone_id
  name    = ""
  type    = "TXT"
  ttl     = "300"
  records = [
    "v=spf1 include:amazonses.com -all"
  ]
}

resource "aws_ses_domain_dkim" "email_dkim" {
  domain = aws_ses_domain_identity.successkpi_net.domain
}

resource "aws_route53_record" "email_dkim_records" {
  count   = 3
  zone_id = var.hosted_zone_id
  name    = "${element(aws_ses_domain_dkim.email_dkim.dkim_tokens, count.index)}._domainkey.${var.ses_domain}"
  type    = "CNAME"
  ttl     = "300"
  records = [
    "${element(aws_ses_domain_dkim.email_dkim.dkim_tokens, count.index)}.dkim.amazonses.com",
  ]
}

resource "aws_route53_record" "route_53_dmarc_txt" {
  zone_id = var.hosted_zone_id
  name    = "_dmarc.${var.ses_domain}"
  type    = "TXT"
  ttl     = "300"
  records = [
    "v=DMARC1; p=quarantine; sp=quarantine; rua=mailto:re+25f631755d09@inbound.dmarcdigests.com; ruf=mailto:dmarc-reports@successkpi.com; pct=100; aspf=r"
  ]
}

resource "aws_ses_domain_mail_from" "domain" {
  count            = var.ses_enable_frommx ? 1 : 0
  domain           = aws_ses_domain_identity.successkpi_net.domain
  mail_from_domain = "mail.${aws_ses_domain_identity.successkpi_net.domain}"
}


resource "aws_route53_record" "ses_domain_mail_from_mx" {
  count   = var.ses_enable_frommx ? 1 : 0
  zone_id = var.hosted_zone_id
  name    = aws_ses_domain_mail_from.domain[0].mail_from_domain
  type    = "MX"
  ttl     = "600"
  records = ["10 feedback-smtp.${data.aws_region.current.name}.amazonses.com"] # Change to the region in which `aws_ses_domain_identity.successkpi_net` is created
}

resource "aws_route53_record" "ses_domain_mail_from_txt" {
  count   = var.ses_enable_frommx ? 1 : 0
  zone_id = var.hosted_zone_id
  name    = aws_ses_domain_mail_from.domain[0].mail_from_domain
  type    = "TXT"
  ttl     = "600"
  records = ["v=spf1 include:amazonses.com -all"]
}

#resource "aws_route53_record" "example_amazonses_dkim_record" {
# count   = 3
#  zone_id = "ABCDEFGHIJ123"
#  name    = "${element(aws_ses_domain_dkim.example.dkim_tokens, count.index)}._domainkey"
#  type    = "CNAME"
#  ttl     = "600"
#  records = ["${element(aws_ses_domain_dkim.example.dkim_tokens, count.index)}.dkim.amazonses.com"]
#}