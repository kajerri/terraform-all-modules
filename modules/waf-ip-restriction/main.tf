data "aws_caller_identity" "current" {}
data "aws_region" "current" {}


resource "aws_wafv2_web_acl" "inbound_acl" {
  name        = var.web_acl_name ## Pass the value
  description = "Inbound ACL for protecting web resources"
  scope       = "CLOUDFRONT"

  # Set up the rules in the following block according to your specific requirements
  default_action {
    block {}
  }

  # Rule to check URI path and custom ip set
  rule {
    name     = "URIAndIPRule"
    priority = 0
    action {
      allow {}
    }
    statement {
      and_statement {
        statement {
          byte_match_statement {
            positional_constraint = "CONTAINS"
            search_string         = "/58286549420/"
            field_to_match {
              uri_path {}
            }

            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          ip_set_reference_statement {
            arn = aws_wafv2_ip_set.custom_ip_set.arn
          }
        }
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "RuleURIMatchAndIPMatchMetrics"
      sampled_requests_enabled   = true
    }
  }


  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "skpi-waf-metric"
    sampled_requests_enabled   = true
  }
}

resource "aws_wafv2_ip_set" "custom_ip_set" {
  name               = "CustomIPSet"
  description        = "Custom IP Set for inbound ACL"
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"

  # List of IP addresses or CIDR blocks that you want to allow
  addresses = [
    "100.36.114.94/32",
    "108.44.159.77/32",
    "136.226.82.206/32",
    "165.225.62.25/32",
    "170.138.0.11/32",
    "170.138.104.250/32",
    "173.66.41.164/32",
    "188.147.4.246/32",
    "216.238.30.89/32",
    "54.146.224.241/32",
    "66.73.201.133/32",
    "71.11.152.76/32",
    "71.114.86.197/32",
    "71.163.132.209/32",
    "72.83.164.231/32",
    "75.227.3.146/32",
    "75.238.239.222/32",
    "75.238.3.225/32",
    "75.238.93.17/32",
    "79.184.234.160/32",
    "79.184.234.233/32",
    "99.102.88.208/32",
  ]
}

resource "aws_wafv2_web_acl_association" "web_acl_association" {
  ## Only create if waf_association_resource_arn is passed on with API gateway or loadbalancer resource arn
  count        = length(var.waf_association_resource_arn) == 0 ? 0 : 1
  resource_arn = var.waf_association_resource_arn # association with API gateway or Loadbalancer resource only
  web_acl_arn  = aws_wafv2_web_acl.inbound_acl.arn
}
