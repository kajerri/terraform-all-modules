#Security group to attach to the RDS instance to allow workstations to connect

resource "aws_security_group" "workspaces-RDS-SG" {
  count       = var.workspaces_enabled ? 1 : 0
  name        = var.workspacesRDSSG.name
  description = var.workspacesRDSSG.description
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Name      = var.workspacesRDSSG.name
    Use       = "MSTR"
    ManagedBy = "Terraform"
  }
}
resource "aws_security_group_rule" "RDSInstanceSG-workspaces-RDS" {
  count             = var.workspaces_enabled ? 1 : 0
  type              = "ingress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = var.workspace_cidr_block
  security_group_id = aws_security_group.workspaces-RDS-SG[0].id
  description       = "workspaces"
}

resource "aws_security_group_rule" "RDSInstanceSG-workspaces-egress" {
  count             = var.workspaces_enabled ? 1 : 0
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.workspaces-RDS-SG[0].id
  description       = "default egress"
}


