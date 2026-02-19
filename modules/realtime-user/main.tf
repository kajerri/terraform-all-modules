data "aws_region" "current" {}

data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}

resource "aws_iam_user" "skpi-realtime" {
  name = "skpi-realtime"
}

resource "aws_iam_policy" "spki-realtime-policy-lambda" {
  name        = "spki-realtime-policy-lambda"
  description = "Realtime Policy"
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "VisualEditor0",
        "Effect" : "Allow",
        "Action" : [
          "lambda:UpdateFunctionCode",
          "lambda:InvokeFunction",
          "lambda:UpdateFunctionConfiguration",
          "lambda:DeleteAlias",
          "lambda:PutFunctionEventInvokeConfig",
          "lambda:InvokeAsync",
          "lambda:DeleteFunction",
          "lambda:PublishVersion",
          "lambda:DeleteFunctionConcurrency",
          "lambda:UpdateAlias",
          "lambda:CreateAlias"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:lambda:*:${data.aws_caller_identity.current.account_id}:function:*"
        ]
      },
      {
        "Sid" : "VisualEditor1",
        "Effect" : "Allow",
        "Action" : [
          "lambda:DeleteProvisionedConcurrencyConfig",
          "lambda:PutProvisionedConcurrencyConfig"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:lambda:*:${data.aws_caller_identity.current.account_id}:function:*:*"
        ]
      },
      {
        "Sid" : "VisualEditor2",
        "Effect" : "Allow",
        "Action" : [
          "lambda:DeleteProvisionedConcurrencyConfig",
          "lambda:PutProvisionedConcurrencyConfig"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:lambda:*:${data.aws_caller_identity.current.account_id}:function:*:*"
        ]
      },
      {
        "Sid" : "VisualEditor3",
        "Effect" : "Allow",
        "Action" : [
          "lambda:CreateEventSourceMapping",
          "lambda:ListEventSourceMappings",
          "lambda:ListFunctions",
          "lambda:ListLayerVersions",
          "lambda:ListLayers"
        ],
        "Resource" : "*"
      }
    ]
  })
}

resource "aws_iam_policy" "spki-realtime-policy-db" {
  name        = "spki-realtime-policy-db"
  description = "Realtime Policy"
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "VisualEditor1",
        "Effect" : "Allow",
        "Action" : [
          "dynamodb:BatchGetItem",
          "dynamodb:BatchWriteItem",
          "dynamodb:ConditionCheckItem",
          "dynamodb:CreateBackup",
          "dynamodb:CreateTable",
          "dynamodb:CreateTableReplica",
          "dynamodb:DeleteItem",
          "dynamodb:DeleteTable",
          "dynamodb:DeleteTableReplica",
          "dynamodb:DescribeKinesisStreamingDestination",
          "dynamodb:DescribeTable",
          "dynamodb:DescribeTableReplicaAutoScaling",
          "dynamodb:DescribeTimeToLive",
          "dynamodb:DisableKinesisStreamingDestination",
          "dynamodb:EnableKinesisStreamingDestination",
          "dynamodb:ExportTableToPointInTime",
          "dynamodb:GetItem",
          "dynamodb:PartiQLDelete",
          "dynamodb:PartiQLInsert",
          "dynamodb:PartiQLSelect",
          "dynamodb:PartiQLUpdate",
          "dynamodb:PutItem",
          "dynamodb:Query",
          "dynamodb:RestoreTableToPointInTime",
          "dynamodb:Scan",
          "dynamodb:UpdateContinuousBackups",
          "dynamodb:UpdateItem",
          "dynamodb:UpdateTable",
          "dynamodb:UpdateTableReplicaAutoScaling",
          "dynamodb:UpdateTimeToLive"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/*"
        ]
      },
      {
        "Sid" : "VisualEditor2",
        "Effect" : "Allow",
        "Action" : [
          "dynamodb:DescribeStream",
          "dynamodb:GetRecords",
          "dynamodb:GetShardIterator",
          "dynamodb:PartiQLSelect",
          "dynamodb:Query",
          "dynamodb:Scan"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/*/stream/*",
          "arn:${data.aws_partition.current.partition}:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/*/index/*"
        ]
      },
      {
        "Sid" : "VisualEditor3",
        "Effect" : "Allow",
        "Action" : [
          "dynamodb:DescribeLimits",
          "dynamodb:ListGlobalTables",
          "dynamodb:ListStreams",
          "dynamodb:ListTables",
          "dynamodb:PurchaseReservedCapacityOfferings"
        ],
        "Resource" : "*"
      }
    ]
  })
}

resource "aws_iam_policy" "spki-realtime-policy-s3" {
  name        = "spki-realtime-policy-s3"
  description = "Realtime Policy"
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "VisualEditor0",
        "Effect" : "Allow",
        "Action" : [
          "s3:GetObjectRetention",
          "s3:DeleteObjectVersion",
          "s3:GetObjectVersionTagging",
          "s3:RestoreObject",
          "s3:PutObjectLegalHold",
          "s3:GetObjectLegalHold",
          "s3:ListMultipartUploadParts",
          "s3:ReplicateObject",
          "s3:GetObjectVersionTorrent",
          "s3:PutObject",
          "s3:GetObject",
          "s3:GetObjectTorrent",
          "s3:AbortMultipartUpload",
          "s3:PutObjectRetention",
          "s3:GetObjectVersionAcl",
          "s3:GetObjectTagging",
          "s3:GetObjectVersionForReplication",
          "s3:DeleteObject",
          "s3:ReplicateDelete",
          "s3:GetObjectVersion"
        ],
        "Resource" : "arn:${data.aws_partition.current.partition}:s3:::*/*"
      },
      {
        "Sid" : "VisualEditor1",
        "Effect" : "Allow",
        "Action" : [
          "s3:PutAnalyticsConfiguration",
          "s3:PutAccessPointConfigurationForObjectLambda",
          "s3:CreateBucket",
          "s3:DeleteAccessPointForObjectLambda",
          "s3:GetStorageLensConfigurationTagging",
          "s3:GetBucketObjectLockConfiguration",
          "s3:GetIntelligentTieringConfiguration",
          "s3:PutLifecycleConfiguration",
          "s3:CreateMultiRegionAccessPoint",
          "s3:GetBucketPolicyStatus",
          "s3:GetBucketWebsite",
          "s3:GetJobTagging",
          "s3:GetMultiRegionAccessPoint",
          "s3:PutReplicationConfiguration",
          "s3:GetBucketNotification",
          "s3:PutBucketCORS",
          "s3:DescribeMultiRegionAccessPointOperation",
          "s3:GetReplicationConfiguration",
          "s3:PutBucketNotification",
          "s3:PutBucketLogging",
          "s3:GetAnalyticsConfiguration",
          "s3:PutBucketObjectLockConfiguration",
          "s3:GetAccessPointForObjectLambda",
          "s3:GetStorageLensDashboard",
          "s3:GetLifecycleConfiguration",
          "s3:GetInventoryConfiguration",
          "s3:GetBucketTagging",
          "s3:PutAccelerateConfiguration",
          "s3:GetAccessPointPolicyForObjectLambda",
          "s3:GetBucketLogging",
          "s3:ListBucketVersions",
          "s3:ListBucket",
          "s3:GetAccelerateConfiguration",
          "s3:GetBucketPolicy",
          "s3:PutEncryptionConfiguration",
          "s3:GetEncryptionConfiguration",
          "s3:GetBucketRequestPayment",
          "s3:DeleteBucketOwnershipControls",
          "s3:UpdateJobPriority",
          "s3:GetMetricsConfiguration",
          "s3:GetBucketOwnershipControls",
          "s3:DeleteBucket",
          "s3:PutBucketVersioning",
          "s3:GetBucketPublicAccessBlock",
          "s3:GetMultiRegionAccessPointPolicyStatus",
          "s3:ListBucketMultipartUploads",
          "s3:PutIntelligentTieringConfiguration",
          "s3:GetMultiRegionAccessPointPolicy",
          "s3:GetAccessPointPolicyStatusForObjectLambda",
          "s3:PutMetricsConfiguration",
          "s3:PutBucketOwnershipControls",
          "s3:DeleteMultiRegionAccessPoint",
          "s3:UpdateJobStatus",
          "s3:GetBucketVersioning",
          "s3:GetBucketAcl",
          "s3:GetAccessPointConfigurationForObjectLambda",
          "s3:PutInventoryConfiguration",
          "s3:GetStorageLensConfiguration",
          "s3:DeleteStorageLensConfiguration",
          "s3:PutBucketRequestPayment",
          "s3:CreateAccessPointForObjectLambda"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:s3:us-east-1:${data.aws_caller_identity.current.account_id}:async-request/mrap/*/*",
          "arn:${data.aws_partition.current.partition}:s3::${data.aws_caller_identity.current.account_id}:accesspoint/*",
          "arn:${data.aws_partition.current.partition}:s3:::*",
          "arn:${data.aws_partition.current.partition}:s3:*:${data.aws_caller_identity.current.account_id}:storage-lens/*",
          "arn:${data.aws_partition.current.partition}:s3-object-lambda:*:${data.aws_caller_identity.current.account_id}:accesspoint/*",
          "arn:${data.aws_partition.current.partition}:s3:*:${data.aws_caller_identity.current.account_id}:job/*"
        ]
      },
      {
        "Sid" : "VisualEditor2",
        "Effect" : "Allow",
        "Action" : [
          "s3:ListStorageLensConfigurations",
          "s3:ListAccessPointsForObjectLambda",
          "s3:GetAccessPoint",
          "s3:GetAccountPublicAccessBlock",
          "s3:ListAllMyBuckets",
          "s3:ListAccessPoints",
          "s3:ListJobs",
          "s3:PutStorageLensConfiguration",
          "s3:ListMultiRegionAccessPoints",
          "s3:CreateJob"
        ],
        "Resource" : "*"
      }
    ]
  })
}

resource "aws_iam_policy" "spki-realtime-policy-other" {
  name        = "spki-realtime-policy-other"
  description = "Realtime Policy"
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "VisualEditor0",
        "Effect" : "Allow",
        "Action" : [
          "logs:GetLogRecord",
          "ecr:UploadLayerPart",
          "ecr:ListImages",
          "logs:GetLogDelivery",
          "logs:ListLogDeliveries",
          "logs:DeleteResourcePolicy",
          "logs:CancelExportTask",
          "ecr:CompleteLayerUpload",
          "ecr:DescribeRepositories",
          "logs:DeleteLogDelivery",
          "logs:DescribeQueryDefinitions",
          "logs:PutDestination",
          "logs:DescribeResourcePolicies",
          "ecr:BatchCheckLayerAvailability",
          "logs:DescribeDestinations",
          "logs:DescribeQueries",
          "logs:PutDestinationPolicy",
          "ecr:GetDownloadUrlForLayer",
          "ecr:GetAuthorizationToken",
          "logs:StopQuery",
          "logs:TestMetricFilter",
          "logs:DeleteDestination",
          "logs:DeleteQueryDefinition",
          "logs:PutQueryDefinition",
          "ecr:PutImage",
          "logs:CreateLogDelivery",
          "logs:PutResourcePolicy",
          "logs:DescribeExportTasks",
          "logs:GetQueryResults",
          "logs:UpdateLogDelivery",
          "ecr:BatchGetImage",
          "ecr:DescribeImages",
          "ecr:InitiateLayerUpload"
        ],
        "Resource" : "*"
      },
      {
        "Sid" : "VisualEditor1",
        "Effect" : "Allow",
        "Action" : [
          "logs:ListTagsLogGroup",
          "logs:DisassociateKmsKey",
          "logs:DeleteSubscriptionFilter",
          "logs:DescribeLogGroups",
          "logs:DeleteLogGroup",
          "logs:DescribeLogStreams",
          "logs:DescribeSubscriptionFilters",
          "logs:StartQuery",
          "logs:DescribeMetricFilters",
          "ssm:GetParameter",
          "logs:CreateLogGroup",
          "logs:CreateExportTask",
          "logs:PutMetricFilter",
          "logs:CreateLogStream",
          "logs:DeleteMetricFilter",
          "logs:DeleteRetentionPolicy",
          "logs:AssociateKmsKey",
          "logs:FilterLogEvents",
          "logs:PutSubscriptionFilter",
          "logs:PutRetentionPolicy",
          "logs:GetLogGroupFields"
        ],
        "Resource" : [
          "arn:${data.aws_partition.current.partition}:ssm:*:${data.aws_caller_identity.current.account_id}:parameter/*",
          "arn:${data.aws_partition.current.partition}:logs:*:${data.aws_caller_identity.current.account_id}:log-group:*"
        ]
      },
      {
        "Sid" : "VisualEditor2",
        "Effect" : "Allow",
        "Action" : [
          "logs:GetLogEvents",
          "logs:DeleteLogStream",
          "logs:PutLogEvents"
        ],
        "Resource" : "arn:${data.aws_partition.current.partition}:logs:*:${data.aws_caller_identity.current.account_id}:log-group:*:log-stream:*"
      }
    ]
  })
}


resource "aws_iam_user_policy_attachment" "skpi-realtime-attach" {
  for_each = toset([
    "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy/spki-realtime-policy-lambda",
    "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy/spki-realtime-policy-db",
    "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy/spki-realtime-policy-s3",
    "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy/spki-realtime-policy-other"
  ])
  user       = aws_iam_user.skpi-realtime.name
  policy_arn = each.value

  depends_on = [
    aws_iam_policy.spki-realtime-policy-lambda,
    aws_iam_policy.spki-realtime-policy-db,
    aws_iam_policy.spki-realtime-policy-s3,
    aws_iam_policy.spki-realtime-policy-other
  ]
}