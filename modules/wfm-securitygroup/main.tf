resource "aws_security_group" "wfm_glue" {
  count       = var.wfm_glue_enabled ? 1 : 0
  name        = var.sg.name
  description = var.sg.description
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Name         = var.sg.name
    Use          = "WFM"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_security_group_rule" "self" {
  count             = var.wfm_glue_enabled ? 1 : 0
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = -1
  self              = true
  security_group_id = aws_security_group.wfm_glue[0].id
  description       = "Self Referencing"
}