# Quotas increase for aws lambda concurrent executions
resource "aws_servicequotas_service_quota" "lambda" {
  quota_code   = "L-B99A9384"
  service_code = "lambda"
  value        = var.concurrent_execution
}

# quotas increase for the number of rules for Cloudwatch eventbridge
resource "aws_servicequotas_service_quota" "eventbridge" {
  count        = var.is_gov_cloud ? 0 : 1
  quota_code   = "L-244521F2"
  service_code = "events"
  value        = var.eventbridge_rule
}

#quotas for the number of elastic ips that you can allocate for EC2-VPC in this Region
resource "aws_servicequotas_service_quota" "elastic-ips" {
  quota_code   = "L-0263D0A3"
  service_code = "ec2"
  value        = var.elastic_ips
}

# quotas increase for kinesis firehose delivery streams
resource "aws_servicequotas_service_quota" "firehose" {
  count        = var.is_gov_cloud ? 0 : 1
  quota_code   = "L-14BB0BE7"
  service_code = "firehose"
  value        = var.delivery_streams
}

# quotas increase for The maximum number of emails that you can send in a 24-hour period.
resource "aws_servicequotas_service_quota" "ses01" {
  quota_code   = "L-804C8AE8"
  service_code = "ses"
  value        = var.sending_quota
}

# quotas increase for aws ses for max send rate (emails/second).
resource "aws_servicequotas_service_quota" "ses02" {
  quota_code   = "L-CDEF9B6B"
  service_code = "ses"
  value        = var.sending_rate
}

# quotas for the number of concurrent batch transcription jobs
resource "aws_servicequotas_service_quota" "transcription01" {
  quota_code   = "L-6F7AB1C9"
  service_code = "transcribe"
  value        = var.batch_transcription
}

# quotas for the number of  Transactions per second, StartTranscriptionJob operation
# resource "aws_servicequotas_service_quota" "transcription02" {
#   quota_code   = "L-6F37B9E3"
#   service_code = "transcribe"
#   value        = var.start_transcription
# }

# quotas for the number of Transactions per second, GetTranscriptionJob operation
resource "aws_servicequotas_service_quota" "transcription03" {
  quota_code   = "L-79130216"
  service_code = "transcribe"
  value        = var.get_transcription
}

resource "aws_servicequotas_service_quota" "security_groups" {
  quota_code   = "L-2AFB9258"
  service_code = "vpc"
  value        = var.security_group_quota
}