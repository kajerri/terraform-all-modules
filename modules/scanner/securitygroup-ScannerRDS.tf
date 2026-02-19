#Security group to attach to the RDS instance to allow workstations to connect

resource "aws_security_group" "scanner-rds-sg" {
  count       = var.scanner_enabled ? 1 : 0
  name        = var.scanner_rds_sg.name
  description = var.scanner_rds_sg.description
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Name         = var.scanner_rds_sg.name
    Use          = "Security Scanner"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}
resource "aws_security_group_rule" "scanner-rds-sg-rule-ingress-tenable" {
  count             = var.scanner_enabled ? 1 : 0
  type              = "ingress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = var.scanner_cidr_block
  security_group_id = aws_security_group.scanner-rds-sg[0].id
  description       = "Scanner"
}

resource "aws_security_group_rule" "scanner-rds-sg-rule-egress" {
  count             = var.scanner_enabled ? 1 : 0
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.scanner-rds-sg[0].id
  description       = "default egress"
}


