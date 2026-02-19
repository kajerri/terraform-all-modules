#For Admin VPC
data "aws_vpcs" "vpcs" {
}
data "aws_vpc" "vpcs" {
  count = var.flowlogs ? length(data.aws_vpcs.vpcs.ids) : 0
  id    = tolist(data.aws_vpcs.vpcs.ids)[count.index]
}
resource "aws_flow_log" "vpc_flow_log" {
  count = var.flowlogs ? length(data.aws_vpcs.vpcs.ids) : 0
  # iam_role_arn         = aws_iam_role.vpcflow_logs_role.arn
  traffic_type         = "ALL"
  log_destination      = aws_s3_bucket.s3VPClogs[count.index].arn
  log_destination_type = "s3"
  vpc_id               = data.aws_vpc.vpcs[count.index].id
  depends_on = [
    aws_s3_bucket.s3VPClogs
  ]
}
resource "aws_s3_bucket" "s3VPClogs" {
  count  = var.flowlogs ? length(data.aws_vpcs.vpcs.ids) : 0
  bucket = "skpi-${data.aws_vpc.vpcs[count.index].id}"
  tags = {
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}
resource "aws_s3_bucket_public_access_block" "s3_pub_access_block" {
  count                   = var.flowlogs ? length(data.aws_vpcs.vpcs.ids) : 0
  bucket                  = aws_s3_bucket.s3VPClogs[count.index].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
  depends_on = [
    aws_s3_bucket.s3VPClogs
  ]
}
#IAM
resource "aws_iam_role" "vpcflow_logs_role" {
  name = "skpi-vpcflow-logs-role"
  tags = {
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "",
      "Effect": "Allow",
      "Principal": {
        "Service": "vpc-flow-logs.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF
}
resource "aws_iam_role_policy" "vpcflow_logs_policy" {
  name   = "skpi-vpcflow-logs-policy"
  role   = aws_iam_role.vpcflow_logs_role.id
  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogGroups",
        "logs:DescribeLogStreams"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ]
}
EOF
}