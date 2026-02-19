resource "aws_vpc" "vpc" {
  cidr_block           = var.vpc.cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name         = var.vpc.name
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_vpc_ipv4_cidr_block_association" "secondary_cidr" {
  count      = var.vpc_secondary_range.enabled ? 1 : 0
  vpc_id     = aws_vpc.vpc.id
  cidr_block = var.vpc_secondary_range.cidr
}

resource "aws_subnet" "prisubnet1" {
  # specify the secondary block secondary_cidr[0] so the dependancies work
  vpc_id                  = var.vpc_secondary_range.enabled ? aws_vpc_ipv4_cidr_block_association.secondary_cidr[0].vpc_id : aws_vpc.vpc.id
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
  # specify the secondary block secondary_cidr[0] so the dependancies work
  vpc_id                  = var.vpc_secondary_range.enabled ? aws_vpc_ipv4_cidr_block_association.secondary_cidr[0].vpc_id : aws_vpc.vpc.id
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
resource "aws_subnet" "prisubnet3" {
  # specify the secondary block secondary_cidr[0] so the dependancies work
  vpc_id                  = var.vpc_secondary_range.enabled ? aws_vpc_ipv4_cidr_block_association.secondary_cidr[0].vpc_id : aws_vpc.vpc.id
  cidr_block              = var.prisubnet3.cidr
  availability_zone       = var.prisubnet3.az
  map_public_ip_on_launch = false

  tags = {
    "Name"       = var.prisubnet3.name,
    "Type"       = "private"
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_subnet" "pubsubnet1" {
  # specify the secondary block secondary_cidr[0] so the dependancies work
  vpc_id                  = var.vpc_secondary_range.enabled ? aws_vpc_ipv4_cidr_block_association.secondary_cidr[0].vpc_id : aws_vpc.vpc.id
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
  # specify the secondary block secondary_cidr[0] so the dependancies work
  vpc_id                  = var.vpc_secondary_range.enabled ? aws_vpc_ipv4_cidr_block_association.secondary_cidr[0].vpc_id : aws_vpc.vpc.id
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
