resource "aws_vpc_endpoint" "s3" {
  count             = var.s3-endpoint-enable ? 1 : 0
  vpc_id            = aws_vpc.vpc.id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.s3"
  vpc_endpoint_type = "Gateway"

  tags = {
    Name         = "app-s3vpcendpoint"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

# Endpoint association with route tables

#s3 association

resource "aws_vpc_endpoint_route_table_association" "s3_private-01" {
  count           = var.s3-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.private-01.id
  vpc_endpoint_id = aws_vpc_endpoint.s3[0].id
}
resource "aws_vpc_endpoint_route_table_association" "s3_priviate-02" {
  count           = var.s3-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.private-02.id
  vpc_endpoint_id = aws_vpc_endpoint.s3[0].id
}
resource "aws_vpc_endpoint_route_table_association" "s3_public-01" {
  count           = var.s3-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.public-01.id
  vpc_endpoint_id = aws_vpc_endpoint.s3[0].id
}
resource "aws_vpc_endpoint_route_table_association" "s3_public-02" {
  count           = var.s3-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.public-02.id
  vpc_endpoint_id = aws_vpc_endpoint.s3[0].id
}
