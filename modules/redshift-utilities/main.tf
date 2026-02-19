data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}

data "aws_iam_roles" "developer-deploy_sso_role" {
  name_regex = "AWSReservedSSO_Developer-deploy_.*"
}

data "aws_iam_roles" "operation-admin_sso_role" {
  name_regex = "AWSReservedSSO_Operations-Admin_.*"
}

data "aws_iam_roles" "mstr-admin_sso_role" {
  name_regex = "AWSReservedSSO_MSTR-Admin_.*"
}

data "aws_iam_roles" "centene-deploy_sso_role" {
  name_regex = "AWSReservedSSO_Centene-Deploy_.*"
}

data "aws_iam_roles" "fed1-deploy_sso_role" {
  name_regex = "AWSReservedSSO_MaxFedPowerUser_.*"
}

locals {
  iam_roles_list = tolist(
    setunion(
      data.aws_iam_roles.developer-deploy_sso_role.arns,
      data.aws_iam_roles.operation-admin_sso_role.arns,
      data.aws_iam_roles.mstr-admin_sso_role.arns,
      data.aws_iam_roles.centene-deploy_sso_role.arns,
      data.aws_iam_roles.fed1-deploy_sso_role.arns
    )
  )
}


resource "aws_iam_role" "redshift-events" {
  name = "redshift-schedule-query-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "redshift.amazonaws.com"
        }
      },
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "events.amazonaws.com"
        }
      },
      {
        Sid    = "AssumeRole",
        Effect = "Allow",
        Principal = {
          AWS = local.iam_roles_list
        },
        Action = "sts:AssumeRole"
      },
    ]
  })

  tags = {
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_iam_policy" "event_policy" {
  name        = "event_policy"
  description = "EventBridge policy"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
            "Action": "events:*",
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": "iam:CreateServiceLinkedRole",
            "Resource": "arn:${data.aws_partition.current.partition}:iam::*:role/aws-service-role/AmazonEventBridgeApiDestinationsServiceRolePolicy",
            "Condition": {
                "StringEquals": {
                    "iam:AWSServiceName": "apidestinations.events.amazonaws.com"
                }
            }
        },
        {
            "Effect": "Allow",
            "Action": [
                "secretsmanager:CreateSecret",
                "secretsmanager:UpdateSecret",
                "secretsmanager:DeleteSecret",
                "secretsmanager:GetSecretValue",
                "secretsmanager:PutSecretValue"
            ],
            "Resource": "arn:${data.aws_partition.current.partition}:secretsmanager:*:*:secret:events!*"
        },
        {
            "Effect": "Allow",
            "Action": "iam:PassRole",
            "Resource": "arn:${data.aws_partition.current.partition}:iam::*:role/*",
            "Condition": {
                "StringLike": {
                    "iam:PassedToService": "events.amazonaws.com"
                }
            }
        }
    ]
}
EOF
}

resource "aws_iam_policy" "redshift_policy" {
  name        = "redshift_policy"
  description = "redshift data full access policy"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "DataAPIPermissions",
            "Effect": "Allow",
            "Action": [
                "redshift-data:BatchExecuteStatement",
                "redshift-data:ExecuteStatement",
                "redshift-data:CancelStatement",
                "redshift-data:ListStatements",
                "redshift-data:GetStatementResult",
                "redshift-data:DescribeStatement",
                "redshift-data:ListDatabases",
                "redshift-data:ListSchemas",
                "redshift-data:ListTables",
                "redshift-data:DescribeTable",
                "redshift:GetClusterCredentials",
                "redshift:*"
            ],
            "Resource": "*"
    }
  ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "events-attach" {
  role       = aws_iam_role.redshift-events.name
  policy_arn = aws_iam_policy.event_policy.arn
}

resource "aws_iam_role_policy_attachment" "redshift-attach" {
  role       = aws_iam_role.redshift-events.name
  policy_arn = aws_iam_policy.redshift_policy.arn
}