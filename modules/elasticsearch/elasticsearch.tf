data "aws_region" "current" {}

data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}

data "aws_vpc" "selected" {
  tags = {
    Name = "${var.es.vpc_name}"
  }
}

resource "aws_iam_service_linked_role" "es" {
  aws_service_name = "es.amazonaws.com"
  description      = "AWSServiceRoleForAmazonElasticsearchService Service-Linked Role"
}

resource "aws_elasticsearch_domain" "es" {
  domain_name           = var.es.domain_name
  elasticsearch_version = var.es.elasticsearch_version

  cluster_config {
    instance_type            = var.es.node_instance_type
    zone_awareness_enabled   = var.es.zone_awareness_enabled
    instance_count           = var.es.instance_count
    dedicated_master_enabled = var.es.dedicated_master_enabled
    dedicated_master_count   = var.es.dedicated_master_count
    dedicated_master_type    = var.es.dedicated_master_type
    dynamic "zone_awareness_config" {
      for_each = var.es.zone_awareness_enabled ? [var.es.availability_zone_count] : []
      content {
        availability_zone_count = var.es.availability_zone_count
      }
    }
  }

  ebs_options {
    ebs_enabled = true
    volume_size = var.es.volume_size
    volume_type = var.es.volume_type # "gp2"
  }

  encrypt_at_rest {
    enabled = true
    # kms_key_id = var.es.kms_key_id
  }

  vpc_options {
    subnet_ids         = var.es_subnets
    security_group_ids = [aws_security_group.es.id]
  }

  # log_publishing_options {
  #   enabled                  = var.es_auditlogs
  #   cloudwatch_log_group_arn = aws_cloudwatch_log_group.es_auditlogs.arn
  #   log_type                 = "AUDIT_LOGS"
  # }

  # log_publishing_options {
  #   cloudwatch_log_group_arn = aws_cloudwatch_log_group.es_auditlogs.arn # var.application-logs
  #   enabled                  = true
  #   log_type                 = "ES_APPLICATION_LOGS"
  # }
  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.es_aapplicationlogs.arn # "arn:${data.aws_partition.current.partition}:logs:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:log-group:/aws/OpenSearchService/domains/${var.es.domain_name}/application-logs"
    enabled                  = true
    log_type                 = "ES_APPLICATION_LOGS"
  }
  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.es_auditlogs.arn # "arn:${data.aws_partition.current.partition}:logs:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:log-group:/aws/OpenSearchService/domains/${var.es.domain_name}/audit-logs"
    enabled                  = true
    log_type                 = "AUDIT_LOGS"
  }
  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.es_slowindexlogs.arn # "arn:${data.aws_partition.current.partition}:logs:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:log-group:/aws/OpenSearchService/domains/${var.es.domain_name}/index-logs"
    enabled                  = true
    log_type                 = "INDEX_SLOW_LOGS"
  }
  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.es_searchlogs.arn # "arn:${data.aws_partition.current.partition}:logs:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:log-group:/aws/OpenSearchService/domains/${var.es.domain_name}/search-logs"
    enabled                  = true
    log_type                 = "SEARCH_SLOW_LOGS"
  }


  domain_endpoint_options {
    enforce_https       = true
    tls_security_policy = "Policy-Min-TLS-1-2-2019-07"
  }

  #If you change the password here, it will reset the passed in elasticsearch
  #After setup we will update the password, so do not change the password here. 
  advanced_security_options {
    enabled                        = true
    internal_user_database_enabled = true
    master_user_options {
      master_user_name     = "elasticmaster"
      master_user_password = "IntialPasswordDoNotEdit1!"
    }
  }

  node_to_node_encryption {
    enabled = true
  }
  #  advanced_options = {
  #    "rest.action.multi.allow_explicit_index" = "true"
  #  }

  access_policies = <<CONFIG
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Action": "es:*",
            "Principal": { "AWS": "*" },
            "Effect": "Allow",
            "Resource": "arn:${data.aws_partition.current.partition}:es:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:domain/${var.es.domain_name}/*"
        }
    ]
}
CONFIG

  tags = {
    Use          = "Elasticsearch",
    Domain       = "${var.es.domain_tag}"
    map-migrated = "d-server-00dejhic9vozyb"
  }
  #  depends_on = [aws_iam_service_linked_role.es]
}


#IAM For Loggroup
resource "aws_cloudwatch_log_group" "es_aapplicationlogs" {
  name              = "opensearch/domains/${var.es.domain_name}/application-logs"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "es_auditlogs" {
  name              = "opensearch/domains/${var.es.domain_name}/audit-logs"
  retention_in_days = 14
}
resource "aws_cloudwatch_log_group" "es_slowindexlogs" {
  name              = "opensearch/domains/${var.es.domain_name}/index-logs"
  retention_in_days = 14
}
resource "aws_cloudwatch_log_group" "es_searchlogs" {
  name              = "opensearch/domains/${var.es.domain_name}/search-logs"
  retention_in_days = 14
}
resource "aws_cloudwatch_log_resource_policy" "es_auditlogs_policy" {
  policy_name     = "es-auditlogs-policy"
  policy_document = <<CONFIG
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "es.amazonaws.com"
      },
      "Action": [
        "logs:PutLogEvents",
        "logs:PutLogEventsBatch",
        "logs:CreateLogStream"
      ],
      "Resource": "arn:aws:logs:*"
    }
  ]
}
CONFIG
}