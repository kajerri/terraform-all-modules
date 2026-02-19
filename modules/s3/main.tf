resource "aws_s3_bucket" "s3bucket" {
  bucket = var.bucket_name
  lifecycle {
    ignore_changes = [server_side_encryption_configuration]
  }
}

resource "aws_s3_bucket_acl" "s3bucket" {
  count  = var.website ? 1 : 0
  bucket = aws_s3_bucket.s3bucket.id
  acl    = "private"
}

resource "aws_s3_bucket_ownership_controls" "s3bucket" {
  bucket = aws_s3_bucket.s3bucket.id

  rule {
    # object_ownership = "BucketOwnerEnforced"
    object_ownership = "BucketOwnerPreferred"
  }
}

# resource "aws_s3_bucket_versioning" "version" {
#   bucket = aws_s3_bucket.s3bucket.id
#   versioning_configuration {
#     status = "Disabled"
#   }
# }

data "aws_iam_policy_document" "s3_policy" {
  statement {
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.s3bucket.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = [var.oai]
    }
  }
}

resource "aws_s3_bucket_policy" "s3bucket" {
  count  = var.website ? 1 : 0
  bucket = aws_s3_bucket.s3bucket.id
  policy = data.aws_iam_policy_document.s3_policy.json
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
  bucket = aws_s3_bucket.s3bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "block_public_acls" {
  bucket = aws_s3_bucket.s3bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_website_configuration" "s3bucket" {
  count  = var.website ? 1 : 0
  bucket = aws_s3_bucket.s3bucket.id
  # expected_bucket_owner = var.expected_bucket_owner

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "bucket_lifecycle" {
  rule {
    id     = "expire_after_120_days"
    status = "Enabled"

    expiration {
      days = 120
    }
  }

  bucket = aws_s3_bucket.s3bucket.id
}

