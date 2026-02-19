resource "aws_vpc" "vpc" {
  cidr_block = var.vpc.cidr
  tags = {
    Name         = var.vpc.name
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_subnet" "prisubnet1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.prisubnet1.cidr
  availability_zone       = var.prisubnet1.az
  map_public_ip_on_launch = false

  tags = {
    "Name"       = var.prisubnet1.name,
    "Type"       = "private"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_subnet" "prisubnet2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.prisubnet2.cidr
  availability_zone       = var.prisubnet2.az
  map_public_ip_on_launch = false

  tags = {
    "Name"       = var.prisubnet2.name,
    "Type"       = "private"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_subnet" "pubsubnet1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.pubsubnet1.cidr
  availability_zone       = var.pubsubnet1.az
  map_public_ip_on_launch = false

  tags = {
    "Name"       = var.pubsubnet1.name,
    "Type"       = "public"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_subnet" "pubsubnet2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.pubsubnet2.cidr
  availability_zone       = var.pubsubnet2.az
  map_public_ip_on_launch = false

  tags = {
    "Name"       = var.pubsubnet2.name,
    "Type"       = "public"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}
