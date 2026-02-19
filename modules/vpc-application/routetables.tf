resource "aws_route_table" "public-01" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name         = "rte-skpi-app-pub-01"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_route_table" "public-02" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name         = "rte-skpi-app-pub-02"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_route_table" "private-01" {
  #  count = "${var.rt-private-02.aviatrix-enable ? 1 : 0}"
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name         = "rte-skpi-app-pri-01"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_route_table" "private-02" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name         = "rte-skpi-app-pri-02"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_route" "route-public-01-igw" {
  route_table_id         = aws_route_table.public-01.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route" "route-public-02-igw" {
  route_table_id         = aws_route_table.public-02.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}


resource "aws_route" "route-private-01-nat" {
  count                  = var.rt-private-01.aviatrix-enable == false && var.rt-private-01.transitgw-id == "" ? 1 : 0
  route_table_id         = aws_route_table.private-01.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.ngw.id
}

resource "aws_route" "route-private-02-nat" {
  count                  = var.rt-private-02.aviatrix-enable == false && var.rt-private-02.transitgw-id == "" ? 1 : 0
  route_table_id         = aws_route_table.private-02.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.ngw.id
}

resource "aws_route" "route-private-01-tgw" {
  count                  = var.rt-private-01.transitgw-id == "" ? 0 : 1
  route_table_id         = aws_route_table.private-01.id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = var.rt-private-01.transitgw-id
}

resource "aws_route" "route-private-02-tgw" {
  count                  = var.rt-private-02.transitgw-id == "" ? 0 : 1
  route_table_id         = aws_route_table.private-02.id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = var.rt-private-02.transitgw-id
}


resource "aws_route_table_association" "public1" {
  subnet_id      = aws_subnet.pubsubnet1.id
  route_table_id = aws_route_table.public-01.id
}

resource "aws_route_table_association" "public2" {
  subnet_id      = aws_subnet.pubsubnet2.id
  route_table_id = aws_route_table.public-02.id
}

resource "aws_route_table_association" "private1" {
  subnet_id      = aws_subnet.prisubnet1.id
  route_table_id = aws_route_table.private-01.id
}

resource "aws_route_table_association" "private2" {
  subnet_id      = aws_subnet.prisubnet2.id
  route_table_id = aws_route_table.private-02.id
}

resource "aws_route_table_association" "private3" {
  subnet_id      = aws_subnet.prisubnet3.id
  route_table_id = aws_route_table.private-01.id
}