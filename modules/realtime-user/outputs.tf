output "users" {
  description = "A list of all created IAM User objects."
  value       = try(aws_iam_user.skpi-realtime, null)
}