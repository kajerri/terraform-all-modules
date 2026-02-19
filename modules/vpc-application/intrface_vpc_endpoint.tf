resource "aws_vpc_endpoint" "interface_vpc_endpoint" {
  for_each          = toset(var.enabled_interface_endpoint_services)
  vpc_id            = aws_vpc.vpc.id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.${each.key}"
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    aws_security_group.kinesis-sg.id,
  ]

  # private_dns_enabled = true

  tags = {
    Name         = "app-${each.key}-vpcendpoint"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}


resource "aws_security_group" "kinesis-sg" {

  name        = "kinesis_endpoint_sg"
  description = "sg for kinesis endpoint"
  vpc_id      = aws_vpc.vpc.id

  tags = {
    Name         = "kinesis_endpoint_sg"
    Use          = "kinesis"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_security_group_rule" "kinesis_ingress" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = var.kinesis_ingress_cidr_block
  security_group_id = aws_security_group.kinesis-sg.id
  description       = "kinesis"
}
