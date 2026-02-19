output "distribution" {
  value = aws_cloudfront_distribution.distribution
}

output "oai_iam_arn" {
  description = "oai iam arn"
  value       = aws_cloudfront_origin_access_identity.oai.iam_arn
}

output "cdn_arn" {
  value = aws_cloudfront_distribution.distribution.arn
}
