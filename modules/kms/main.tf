data "aws_caller_identity" "current" {}

data "aws_region" "current" {}
data "aws_partition" "current" {}

resource "aws_kms_key" "key" {
  description             = "KMS key for elastic search"
  key_usage               = "ENCRYPT_DECRYPT"
  deletion_window_in_days = 30
  is_enabled              = true
  enable_key_rotation     = true
  policy                  = data.aws_iam_policy_document.es_key_policy.json
  tags = {
    ManagedBy    = "Terraform"
    Name         = "KMS"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_kms_alias" "key_alias" {
  name          = format("alias/%s", "es")
  target_key_id = aws_kms_key.key.id
}

data "aws_iam_policy_document" "es_key_policy" {
  statement {
    sid    = "Allow access through OpenSearch Service for all principals in the account that are authorized to use OpenSearch Service"
    effect = "Allow"
    actions = ["kms:Encrypt",
      "kms:Decrypt",
      "kms:ReEncrypt*",
      "kms:GenerateDataKey*",
      "kms:CreateGrant",
    "kms:DescribeKey"]
    resources = [
      "*"
    ]

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "kms:ViaService"

      values = [
        "es.${data.aws_region.current.name}.amazonaws.com"
      ]
    }
    condition {
      test     = "StringEquals"
      variable = "kms:CallerAccount"

      values = [
        data.aws_caller_identity.current.account_id
      ]
    }
  }

  statement {
    sid    = "Allow direct access to key metadata to the account"
    effect = "Allow"
    actions = ["kms:Describe*",
      "kms:Get*",
      "kms:List*",
    "kms:RevokeGrant"]
    resources = ["*"]

    principals {
      type = "AWS"
      identifiers = [
        "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"
      ]
    }
  }

  statement {
    sid    = "Allow OpenSearch service principals to describe the key directly"
    effect = "Allow"
    actions = [
      "kms:Describe*",
      "kms:Get*",
      "kms:List*"
    ]
    resources = ["*"]

    principals {
      type = "Service"
      identifiers = [
        "es.amazonaws.com"
      ]
    }
  }
}
