data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}
data "aws_region" "current" {}

resource "aws_iam_role" "lambda-cross-account-access-role" {
  name = "lambda-cross-account-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          AWS = ["arn:aws:iam::433171370585:role/skpi-csp-admin-services-role"]
        }
      }
    ]
  })

  tags = {
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
    used-by      = "Global Admin Portal"
  }
}

resource "aws_iam_policy" "s3_sync_policy" {
  name        = "s3_sync_policy"
  description = "s3 sync inline policy"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "iam:AttachRolePolicy",
                "iam:CreatePolicy",
                "iam:CreatePolicyVersion",
                "iam:CreateRole",
                "iam:DeletePolicyVersion",
                "iam:GetPolicy",
                "iam:GetPolicyVersion",
                "iam:GetRole",
                "iam:ListAttachedRolePolicies",
                "iam:UpdateAssumeRolePolicy"
            ],
            "Resource": [
                "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy/genesys-s3-export-policy",
                "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy/skpi-s3sync-policy",
                "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:role/${var.skpi_prefix}-genesys-export-s3-export",
                "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:role/skpi-s3sync-role",
                "arn:${data.aws_partition.current.partition}:lambda:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:function:s3syncroleupdate"
            ] 
        }
    ]
}
EOF
}

resource "aws_iam_policy" "default_csp_policy" {
  name        = "default_csp_policy"
  description = "default csp policy"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "DataAPIPermissions",
            "Effect": "Allow",
            "Action": [
                "aws-marketplace:BatchMeterUsage",
                "cloudwatch:*",
                "cognito-idp:*",
                "connect:GetCurrentMetricData",
                "dynamodb:*",
                "ec2:AssignPrivateIpAddresses",
                "ec2:AttachNetworkInterface",
                "ec2:CreateNetworkInterface",
                "ec2:CreateNetworkInterfacePermission",
                "ec2:DeleteNetworkInterface",
                "ec2:DeleteNetworkInterfacePermission",
                "ec2:DescribeInstances",
                "ec2:DescribeNetworkInterfaces",
                "ec2:ModifyVpcEndpointServicePermissions",
                "ec2:ResetSnapshotAttribute",
                "ec2:UnassignPrivateIpAddresses",
                "events:*",
                "firehose:DeleteDeliveryStream",
                "firehose:PutRecord",
                "firehose:PutRecordBatch",
                "firehose:UpdateDestination",
                "lambda:*",
                "lambda:InvokeFunction",
                "logs:CreateLogGroup",
                "logs:CreateLogStream",
                "logs:PutLogEvents",
                "redshift-data:*",
                "redshift:CreateTags",
                "redshift:DeleteTags",
                "redshift:Describe*",
                "redshift:ExecuteQuery",
                "redshift:FetchResults",
                "redshift:Get*",
                "redshift:GetClusterCredentials",
                "redshift:List*",
                "redshift:ViewQueriesFromConsole",
                "redshift:ViewQueriesInConsole",
                "s3:DeleteObject",
                "s3:GetBucketNotification",
                "s3:GetObject",
                "s3:ListBucket",
                "s3:PutBucketNotification",
                "s3:PutObject",
                "secretsmanager:GetSecretValue",
                "ssm:GetParameter",
                "sts:AssumeRole",
                "sts:GetFederationToken"
            ],
            "Resource": "*"
    }
  ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "sysync-attach" {
  role       = aws_iam_role.lambda-cross-account-access-role.name
  policy_arn = aws_iam_policy.s3_sync_policy.arn
}

resource "aws_iam_role_policy_attachment" "default_csp-attach" {
  role       = aws_iam_role.lambda-cross-account-access-role.name
  policy_arn = aws_iam_policy.default_csp_policy.arn
}