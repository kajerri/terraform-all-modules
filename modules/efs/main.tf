resource "aws_efs_file_system" "efs" {
  creation_token                  = var.creation_token
  performance_mode                = "generalPurpose"
  throughput_mode                 = var.throughput_mode
  provisioned_throughput_in_mibps = var.throughput_in_mbps
  encrypted                       = "true"
  tags = {
    ManagedBy    = "Terraform"
    Name         = var.creation_token
    map-migrated = "d-server-00dejhic9vozyb"
  }

  lifecycle_policy {
    transition_to_ia = "AFTER_30_DAYS"
  }

  lifecycle_policy {
    transition_to_primary_storage_class = "AFTER_1_ACCESS"
  }
}

resource "aws_efs_mount_target" "efs_mp" {
  count           = length(var.subnet_ids)
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = var.subnet_ids[count.index]
  security_groups = [var.security_group_id]
}

resource "aws_efs_access_point" "efs_ap" {
  file_system_id = aws_efs_file_system.efs.id
  root_directory {
    path = "/python/packages"
    creation_info {
      owner_gid   = 1000
      owner_uid   = 1000
      permissions = 755
    }
  }
  posix_user {
    gid = 1000
    uid = 1000
  }

  tags = {
    ManagedBy    = "Terraform"
    Name         = var.creation_token
    map-migrated = "d-server-00dejhic9vozyb"
  }
}

resource "aws_efs_backup_policy" "policy" {

  file_system_id = aws_efs_file_system.efs.id


  backup_policy {

    status = "ENABLED"

  }

}