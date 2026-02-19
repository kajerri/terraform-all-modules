resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name         = "igw-skpi-application"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_eip" "eip_nat" {
  # EIP may require IGW to exist prior to association.
  depends_on = [aws_internet_gateway.igw]
  tags = {
    Name         = "ngw-application"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_nat_gateway" "ngw" {
  allocation_id = aws_eip.eip_nat.id
  subnet_id     = aws_subnet.pubsubnet1.id

  tags = {
    Name         = "ngw-application"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}
