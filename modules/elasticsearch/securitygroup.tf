resource "aws_security_group" "es" {
  name        = "NEW-spki-elasticsearch"
  description = "NEW-spki-elasticsearch"
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Use          = "Elasticsearch"
    Name         = "NEW-spki-elasticsearch"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_security_group_rule" "es-workspaces" {
  count             = var.workspaces_enabled ? 1 : 0
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = var.workspace_cidr_block
  security_group_id = aws_security_group.es.id
  description       = "Workspaces to elasticsearch"
}

resource "aws_security_group_rule" "es-web" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = var.es_cidr_blocks
  security_group_id = aws_security_group.es.id
  description       = "web"
}

resource "aws_security_group_rule" "es-egress" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.es.id
  description       = "default egress"
}