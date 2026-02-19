resource "aws_security_group" "skpi-efs-inbound-sg" {
  name        = "skpi-efs-inbound-sg"
  description = "Inbound EFS Security Group"
  vpc_id      = data.aws_vpc.selected.id

  ingress {
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    cidr_blocks = var.private_cidr_block
    description = "EFS inbound"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "default egress"
  }

  tags = {
    Use          = "EFS"
    Name         = "skpi-efs-inbound-sg"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}
