resource "aws_security_group" "workspacesSG" {
  name        = var.workspacesSG.name
  description = var.workspacesSG.description
  vpc_id      = data.aws_vpc.selected.id

  ingress {
    from_port   = 8443
    to_port     = 8443
    protocol    = "tcp"
    cidr_blocks = var.workspace_cidr_block
  }

  ingress {
    from_port   = 34952
    to_port     = 34952
    protocol    = "tcp"
    cidr_blocks = var.workspace_cidr_block
  }

  ingress {
    from_port   = 5432
    to_port     = 8443
    protocol    = "tcp"
    cidr_blocks = var.workspace_cidr_block
  }

  ingress {
    from_port   = 34952
    to_port     = 34952
    protocol    = "tcp"
    cidr_blocks = var.workspace_cidr_block
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = var.workspacesSG.name
    Use       = "MSTR"
    ManagedBy = "Terraform"
  }
}
