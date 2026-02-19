

resource "aws_security_group" "redshift" {
  name        = var.sg.name
  description = var.sg.description
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Name         = var.sg.name
    Use          = "Redshift"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_security_group_rule" "redshift-workspaces" {
  count             = var.workspaces_enabled ? 1 : 0
  type              = "ingress"
  from_port         = 5439
  to_port           = 5439
  protocol          = "tcp"
  cidr_blocks       = var.workspace_cidr_block
  security_group_id = aws_security_group.redshift.id
  description       = "Workspaces to redshift"
}

resource "aws_security_group_rule" "redshift-rds-private" {
  type              = "ingress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = var.private_cidr_block
  security_group_id = aws_security_group.redshift.id
  description       = "RDS"
}

resource "aws_security_group_rule" "redshift-rds-workspace" {
  type              = "ingress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = var.workspace_cidr_block
  security_group_id = aws_security_group.redshift.id
  description       = "RDS"
}

resource "aws_security_group_rule" "redshift-private" {
  type              = "ingress"
  from_port         = 5439
  to_port           = 5439
  protocol          = "tcp"
  cidr_blocks       = var.private_cidr_block
  security_group_id = aws_security_group.redshift.id
  description       = "private to redshift"
}

resource "aws_security_group_rule" "redshift-egress" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.redshift.id
  description       = "default egress"
}


