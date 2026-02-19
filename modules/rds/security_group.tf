data "aws_vpc" "selected" {
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_security_group" "rds" {

  name        = "rds_postgres_eval_sg"
  description = "sg for rds postgres"
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Name         = "rds_postgres_eval_sg"
    Use          = "RDS"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_security_group_rule" "rds-ingress-private" {
  count             = length(var.private_cidrs)
  type              = "ingress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = [var.private_cidrs[count.index]]
  security_group_id = aws_security_group.rds.id
  description       = "RDS"
}