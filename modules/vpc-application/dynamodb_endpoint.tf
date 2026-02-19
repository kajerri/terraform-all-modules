resource "aws_vpc_endpoint" "dynamodb" {
  count             = var.dynamodb-endpoint-enable ? 1 : 0
  vpc_id            = aws_vpc.vpc.id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.dynamodb"
  vpc_endpoint_type = "Gateway"

  tags = {
    Name         = "app-dynamodbvpcendpoint"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

# Dynamo association

resource "aws_vpc_endpoint_route_table_association" "dd_private-01" {
  count           = var.dynamodb-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.private-01.id
  vpc_endpoint_id = aws_vpc_endpoint.dynamodb[0].id
}
resource "aws_vpc_endpoint_route_table_association" "dd_private-02" {
  count           = var.dynamodb-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.private-02.id
  vpc_endpoint_id = aws_vpc_endpoint.dynamodb[0].id
}
resource "aws_vpc_endpoint_route_table_association" "dd_public-01" {
  count           = var.dynamodb-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.public-01.id
  vpc_endpoint_id = aws_vpc_endpoint.dynamodb[0].id
}
resource "aws_vpc_endpoint_route_table_association" "dd_public-02" {
  count           = var.dynamodb-endpoint-enable ? 1 : 0
  route_table_id  = aws_route_table.public-02.id
  vpc_endpoint_id = aws_vpc_endpoint.dynamodb[0].id
}
