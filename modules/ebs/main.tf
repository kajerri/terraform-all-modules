resource "aws_ebs_encryption_by_default" "ebs_encryption" {
  enabled = var.ebs_default_encryption
}