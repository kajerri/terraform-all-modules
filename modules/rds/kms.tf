resource "aws_kms_key" "rds_key" {
  description             = "KMS key for elastic search"
  key_usage               = "ENCRYPT_DECRYPT"
  deletion_window_in_days = 30
  is_enabled              = true
  enable_key_rotation     = true
  policy                  = data.aws_iam_policy_document.rds.json
  tags = {
    ManagedBy    = "Terraform"
    Name         = "rds_key"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_kms_alias" "key_alias" {
  name          = format("alias/%s", "rds")
  target_key_id = aws_kms_key.rds_key.id
}

data "aws_iam_policy_document" "rds" {
  policy_id = "key-policy-rds"
  statement {
    sid = "Enable IAM User Permissions"
    actions = [
      "kms:*"
    ]
    effect = "Allow"
    principals {
      type = "AWS"
      identifiers = [
        format(
          "arn:%s:iam::%s:root",
          data.aws_partition.current.partition,
          data.aws_caller_identity.current.account_id
        )
      ]
    }
    resources = ["*"]
  }
  statement {
    sid = "AllowCloudWatchLogs"
    actions = [
      "kms:Encrypt*",
      "kms:Decrypt*",
      "kms:ReEncrypt*",
      "kms:GenerateDataKey*",
      "kms:Describe*"
    ]
    effect = "Allow"
    principals {
      type = "Service"
      identifiers = [
        "rds.amazonaws.com",
      ]
    }
    resources = ["*"]
  }
}

########## KMS Key mstr_password_encryption_key for MicroStrategy ###################
resource "aws_kms_key" "mstr_key" {
  description             = "KMS key for MSTR"
  key_usage               = "ENCRYPT_DECRYPT"
  deletion_window_in_days = 30
  is_enabled              = true
  enable_key_rotation     = true
  policy                  = data.aws_iam_policy_document.mstr_password_encryption_key.json
  tags = {
    ManagedBy = "Terraform"
    Name      = "mstr_password_encryption_key_new"
  }
}

resource "aws_kms_alias" "mstr_key_alias" {
  name          = format("alias/%s", "mstr_password_encryption_key_new")
  target_key_id = aws_kms_key.mstr_key.id
}

data "aws_iam_policy_document" "mstr_password_encryption_key" {
  policy_id = "key-consolepolicy"
  statement {
    sid    = "Enable IAM User Permissions"
    effect = "Allow"
    actions = [
      "kms:*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:role/MSTRInstanceProfileRole-${data.aws_region.current.name}",
        "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"
      ]
    }
    resources = ["*"]
  }
}
