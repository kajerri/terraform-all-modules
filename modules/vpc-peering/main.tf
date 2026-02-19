resource "aws_vpc_peering_connection" "peering" {
  peer_owner_id = data.aws_caller_identity.current.account_id
  peer_vpc_id   = data.aws_vpc.selected.id
  vpc_id        = var.accepter-vpc
  auto_accept   = true

  tags = {
    Name         = var.tag-name
    ManagedBy    = "Terraform"
    map-migrated = "d-server-00dejhic9vozyb"
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}


