data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

data "aws_lambda_function" "edge_lambda" {
  count         = var.lookup_lambda_edge ? 1 : 0
  function_name = var.edge_lambda_function_name
}

resource "aws_cloudfront_origin_access_identity" "oai" {
  comment = var.s3_origins[0].origin_id
}
resource "aws_cloudfront_distribution" "distribution" {

  # wheather or not the distribution is enabled
  enabled = var.enabled

  # wheather or not IPV6 is enabled
  is_ipv6_enabled = var.ipv6_enabled

  # attach the WAF when an Id is given
  web_acl_id = length(var.waf_id) == 0 ? null : var.waf_id

  default_root_object = var.default_root_object

  comment      = var.comment
  http_version = var.http_version
  tags         = var.tags

  # wire in any aliases given
  aliases = var.aliases

  # country restrictions
  restrictions {
    geo_restriction {
      restriction_type = var.geo_restriction.type
      locations        = var.geo_restriction.locations
    }
  }

  # price class for the distribution
  price_class = var.price_class

  # configuration for ACM certificate
  viewer_certificate {
    acm_certificate_arn            = var.acm_certificate_arn
    minimum_protocol_version       = "TLSv1.2_2021"
    ssl_support_method             = "sni-only"
    cloudfront_default_certificate = false

  }

  origin {
    domain_name = var.s3_origins[0].domain_name
    origin_id   = var.s3_origins[0].origin_id
    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.oai.cloudfront_access_identity_path
    }
  }


  default_cache_behavior {
    allowed_methods        = try(var.default_cache_behavior.allowed_methods, ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"])
    cached_methods         = try(var.default_cache_behavior.cached_methods, ["GET", "HEAD"])
    target_origin_id       = var.s3_origins[0].origin_id # var.default_cache_behavior.origin_id
    default_ttl            = try(var.default_cache_behavior.default_ttl, 86400)
    min_ttl                = try(var.default_cache_behavior.min_ttl, 0)
    max_ttl                = try(var.default_cache_behavior.max_ttl, 31536000)
    viewer_protocol_policy = try(var.default_cache_behavior.viewer_protocol_policy, "redirect-to-https")
    dynamic "lambda_function_association" {
      # count        = var.lookup_lambda_edge ? 1 : 0
      for_each = var.lookup_lambda_edge ? [0] : []
      content {
        event_type   = "origin-response"
        include_body = false
        lambda_arn   = data.aws_lambda_function.edge_lambda[0].qualified_arn
      }
    }

    forwarded_values {
      cookies {
        forward           = var.default_cache_behavior.forward_cookies
        whitelisted_names = length(var.default_cache_behavior.forward_cookies_whitelist) == 0 ? null : var.default_cache_behavior.forward_cookies_whitelist
      }
      headers                 = var.default_cache_behavior.forward_headers
      query_string            = var.default_cache_behavior.forward_querystring
      query_string_cache_keys = length(var.default_cache_behavior.forward_querystring_cache_keys) == 0 ? null : var.default_cache_behavior.forward_querystring_cache_keys
    }
    # dynamic "lambda_function_association" {
    #   iterator = x
    #   for_each = try(var.default_cache_behavior.lambda_function_association, [])
    #   content {
    #     event_type   = x.value.event_type
    #     lambda_arn   = x.value.lambda_arn
    #     include_body = x.value.include_body
    #   }
    # }
    # dynamic "function_association" {
    #   iterator = x
    #   for_each = try(var.default_cache_behavior.function_association, [])
    #   content {
    #     event_type   = x.value.event_type
    #     function_arn = x.value.function_arn
    #   }
    # }
  }

  #   dynamic "ordered_cache_behavior" {
  #     iterator = x
  #     for_each = var.cache_behaviors
  #     content {
  #       path_pattern           = x.value.path_pattern
  #       target_origin_id       = x.value.origin_id
  #       allowed_methods        = try(x.value.allowed_methods, ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"])
  #       cached_methods         = try(x.value.cached_methods, ["GET", "HEAD"])
  #       min_ttl                = try(x.value.min_ttl, 0)
  #       default_ttl            = try(x.value.default_ttl, 86400)
  #       max_ttl                = try(x.value.max_ttl, 31536000)
  #       viewer_protocol_policy = try(x.value.viewer_protocol_policy, "redirect-to-https")
  #       compress               = try(x.value.compress, "false")

  #       forwarded_values {
  #         cookies {
  #           forward           = try(x.value.forward_cookies, "none")
  #           whitelisted_names = try(x.value.forward_cookies_whitelist, null)
  #         }
  #         headers                 = try(x.value.forward_headers, null)
  #         query_string            = try(x.value.forward_querystring, true)
  #         query_string_cache_keys = try(x.value.forward_querystring_cache_keys, null)
  #       }
  #       dynamic "lambda_function_association" {
  #         iterator = y
  #         for_each = try(x.value.lambda_function_association, [])
  #         content {
  #           event_type   = y.value.event_type
  #           lambda_arn   = y.value.lambda_arn
  #           include_body = y.value.include_body
  #         }
  #       }
  #       dynamic "function_association" {
  #         iterator = y
  #         for_each = try(x.value.function_association, [])
  #         content {
  #           event_type   = y.value.event_type
  #           function_arn = y.value.function_arn
  #         }
  #       }
  #     }
  #   }
}
