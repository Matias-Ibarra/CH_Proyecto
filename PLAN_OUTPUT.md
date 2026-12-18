# PLAN_OUTPUT

Salidas ejecutadas contra LocalStack (http://localhost:4566) desde un entorno vacio.

## 0. bootstrap: tflocal apply (bucket del state y tabla DynamoDB de locking)
```

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_dynamodb_table.tf_lock will be created
  + resource "aws_dynamodb_table" "tf_lock" {
      + arn              = (known after apply)
      + billing_mode     = "PAY_PER_REQUEST"
      + hash_key         = "LockID"
      + id               = (known after apply)
      + name             = "pulso-tflock-dev"
      + read_capacity    = (known after apply)
      + region           = "us-east-1"
      + stream_arn       = (known after apply)
      + stream_label     = (known after apply)
      + stream_view_type = (known after apply)
      + tags_all         = (known after apply)
      + write_capacity   = (known after apply)

      + attribute {
          + name = "LockID"
          + type = "S"
        }

      + global_secondary_index (known after apply)

      + global_table_witness (known after apply)

      + point_in_time_recovery (known after apply)

      + server_side_encryption (known after apply)

      + ttl (known after apply)

      + warm_throughput (known after apply)
    }

  # aws_s3_bucket.state will be created
  + resource "aws_s3_bucket" "state" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-tfstate-dev"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = false
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags_all                    = (known after apply)
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # aws_s3_bucket_public_access_block.state will be created
  + resource "aws_s3_bucket_public_access_block" "state" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # aws_s3_bucket_server_side_encryption_configuration.state will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # aws_s3_bucket_versioning.state will be created
  + resource "aws_s3_bucket_versioning" "state" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

Plan: 5 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + lock_table_name = "pulso-tflock-dev"
  + state_bucket    = "pulso-tfstate-dev"
aws_s3_bucket.state: Creating...
aws_dynamodb_table.tf_lock: Creating...
aws_s3_bucket.state: Creation complete after 2s [id=pulso-tfstate-dev]
aws_s3_bucket_versioning.state: Creating...
aws_s3_bucket_server_side_encryption_configuration.state: Creating...
aws_s3_bucket_public_access_block.state: Creating...
aws_s3_bucket_server_side_encryption_configuration.state: Creation complete after 0s [id=pulso-tfstate-dev]
aws_s3_bucket_public_access_block.state: Creation complete after 0s [id=pulso-tfstate-dev]
aws_s3_bucket_versioning.state: Creation complete after 1s [id=pulso-tfstate-dev]
aws_dynamodb_table.tf_lock: Creation complete after 8s [id=pulso-tflock-dev]

Apply complete! Resources: 5 added, 0 changed, 0 destroyed.

Outputs:

lock_table_name = "pulso-tflock-dev"
state_bucket = "pulso-tfstate-dev"
```

## 1. tflocal plan (environments/dev)
```

Warning: Deprecated Parameter

The parameter "dynamodb_table" is deprecated. Use parameter "use_lockfile"
instead.
module.kinesis.data.aws_iam_policy_document.firehose_assume: Reading...
module.identity.data.aws_iam_policy_document.procesamiento_trust: Reading...
module.identity.data.aws_caller_identity.current: Reading...
module.kinesis.data.aws_iam_policy_document.firehose_assume: Read complete after 0s [id=448001158]
module.identity.data.aws_iam_policy_document.procesamiento_trust: Read complete after 0s [id=1237821689]
module.identity.data.aws_caller_identity.current: Read complete after 0s [id=000000000000]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create
 <= read (data resources)

Terraform will perform the following actions:

  # aws_iam_user.auditor will be created
  + resource "aws_iam_user" "auditor" {
      + arn           = (known after apply)
      + force_destroy = false
      + id            = (known after apply)
      + name          = "pulso-dev-auditor"
      + path          = "/"
      + tags_all      = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id     = (known after apply)
    }

  # module.data_lake.aws_s3_bucket.data_lake["bronze"] will be created
  + resource "aws_s3_bucket" "data_lake" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-dev-bronze"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = true
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags                        = {
          + "Layer" = "bronze"
        }
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "Layer"       = "bronze"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # module.data_lake.aws_s3_bucket.data_lake["gold"] will be created
  + resource "aws_s3_bucket" "data_lake" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-dev-gold"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = true
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags                        = {
          + "Layer" = "gold"
        }
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "Layer"       = "gold"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # module.data_lake.aws_s3_bucket.data_lake["silver"] will be created
  + resource "aws_s3_bucket" "data_lake" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-dev-silver"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = true
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags                        = {
          + "Layer" = "silver"
        }
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "Layer"       = "silver"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # module.data_lake.aws_s3_bucket_public_access_block.security["bronze"] will be created
  + resource "aws_s3_bucket_public_access_block" "security" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # module.data_lake.aws_s3_bucket_public_access_block.security["gold"] will be created
  + resource "aws_s3_bucket_public_access_block" "security" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # module.data_lake.aws_s3_bucket_public_access_block.security["silver"] will be created
  + resource "aws_s3_bucket_public_access_block" "security" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["bronze"] will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["gold"] will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["silver"] will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # module.data_lake.aws_s3_bucket_versioning.versioning["bronze"] will be created
  + resource "aws_s3_bucket_versioning" "versioning" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

  # module.data_lake.aws_s3_bucket_versioning.versioning["silver"] will be created
  + resource "aws_s3_bucket_versioning" "versioning" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

  # module.identity.data.aws_iam_policy_document.auditoria_lectura will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "auditoria_lectura" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "s3:GetBucketLocation",
              + "s3:GetBucketPolicy",
              + "s3:GetBucketPublicAccessBlock",
              + "s3:GetBucketVersioning",
              + "s3:GetEncryptionConfiguration",
              + "s3:ListBucket",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "LeerConfigBucketsDelProyecto"
        }
      + statement {
          + actions   = [
              + "ec2:DescribeInternetGateways",
              + "ec2:DescribeRouteTables",
              + "ec2:DescribeSubnets",
              + "ec2:DescribeVpcEndpoints",
              + "ec2:DescribeVpcs",
            ]
          + effect    = "Allow"
          + resources = [
              + "*",
            ]
          + sid       = "DescribirRed"
        }
      + statement {
          + actions   = [
              + "iam:GetRole",
              + "iam:GetRolePolicy",
              + "iam:ListAttachedRolePolicies",
              + "iam:ListRolePolicies",
            ]
          + effect    = "Allow"
          + resources = [
              + "arn:aws:iam::000000000000:role/pulso-dev-*",
            ]
          + sid       = "LeerRolesDelProyecto"
        }
      + statement {
          + actions   = [
              + "iam:GetPolicy",
              + "iam:GetPolicyVersion",
              + "iam:ListPolicyVersions",
            ]
          + effect    = "Allow"
          + resources = [
              + "arn:aws:iam::000000000000:policy/pulso-dev-*",
            ]
          + sid       = "LeerPoliticasDelProyecto"
        }
    }

  # module.identity.data.aws_iam_policy_document.auditoria_trust will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "auditoria_trust" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions = [
              + "sts:AssumeRole",
            ]

          + principals {
              + identifiers = [
                  + (known after apply),
                ]
              + type        = "AWS"
            }
        }
    }

  # module.identity.data.aws_iam_policy_document.procesamiento_s3 will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "procesamiento_s3" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "s3:ListBucket",
            ]
          + resources = [
              + (known after apply),
            ]
          + sid       = "ListarSoloPrefijo"

          + condition {
              + test     = "StringLike"
              + values   = [
                  + "eventos/*",
                ]
              + variable = "s3:prefix"
            }
        }
      + statement {
          + actions   = [
              + "s3:GetObject",
              + "s3:PutObject",
            ]
          + resources = [
              + (known after apply),
            ]
          + sid       = "LeerEscribirPrefijo"
        }
    }

  # module.identity.aws_iam_policy.auditoria_lectura will be created
  + resource "aws_iam_policy" "auditoria_lectura" {
      + arn              = (known after apply)
      + attachment_count = (known after apply)
      + description      = "Solo lectura: configuración de buckets, red y roles del proyecto."
      + id               = (known after apply)
      + name             = "pulso-dev-auditoria-lectura"
      + name_prefix      = (known after apply)
      + path             = "/"
      + policy           = (known after apply)
      + policy_id        = (known after apply)
      + tags_all         = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.identity.aws_iam_policy.procesamiento_s3 will be created
  + resource "aws_iam_policy" "procesamiento_s3" {
      + arn              = (known after apply)
      + attachment_count = (known after apply)
      + description      = "Mínimo privilegio: lectura/escritura sobre un único prefijo del data lake"
      + id               = (known after apply)
      + name             = "pulso-dev-procesamiento-s3"
      + name_prefix      = (known after apply)
      + path             = "/"
      + policy           = (known after apply)
      + policy_id        = (known after apply)
      + tags_all         = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.identity.aws_iam_role.auditoria will be created
  + resource "aws_iam_role" "auditoria" {
      + arn                   = (known after apply)
      + assume_role_policy    = (known after apply)
      + create_date           = (known after apply)
      + description           = "Solo lectura para auditoría del plano de control."
      + force_detach_policies = false
      + id                    = (known after apply)
      + managed_policy_arns   = (known after apply)
      + max_session_duration  = 3600
      + name                  = "pulso-dev-rol-auditoria"
      + name_prefix           = (known after apply)
      + path                  = "/"
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id             = (known after apply)

      + inline_policy (known after apply)
    }

  # module.identity.aws_iam_role.procesamiento will be created
  + resource "aws_iam_role" "procesamiento" {
      + arn                   = (known after apply)
      + assume_role_policy    = jsonencode(
            {
              + Statement = [
                  + {
                      + Action    = "sts:AssumeRole"
                      + Effect    = "Allow"
                      + Principal = {
                          + Service = [
                              + "lambda.amazonaws.com",
                              + "kinesisanalytics.amazonaws.com",
                            ]
                        }
                    },
                ]
              + Version   = "2012-10-17"
            }
        )
      + create_date           = (known after apply)
      + force_detach_policies = false
      + id                    = (known after apply)
      + managed_policy_arns   = (known after apply)
      + max_session_duration  = 3600
      + name                  = "pulso-dev-rol-procesamiento"
      + name_prefix           = (known after apply)
      + path                  = "/"
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id             = (known after apply)

      + inline_policy (known after apply)
    }

  # module.identity.aws_iam_role_policy_attachment.auditoria will be created
  + resource "aws_iam_role_policy_attachment" "auditoria" {
      + id         = (known after apply)
      + policy_arn = (known after apply)
      + role       = "pulso-dev-rol-auditoria"
    }

  # module.identity.aws_iam_role_policy_attachment.procesamiento_s3 will be created
  + resource "aws_iam_role_policy_attachment" "procesamiento_s3" {
      + id         = (known after apply)
      + policy_arn = (known after apply)
      + role       = "pulso-dev-rol-procesamiento"
    }

  # module.kinesis.data.aws_iam_policy_document.firehose will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "firehose" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "kinesis:DescribeStream",
              + "kinesis:DescribeStreamSummary",
              + "kinesis:GetRecords",
              + "kinesis:GetShardIterator",
              + "kinesis:ListShards",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "ReadFromKinesisStream"
        }
      + statement {
          + actions   = [
              + "kms:Decrypt",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "DecryptStreamWithKms"
        }
      + statement {
          + actions   = [
              + "s3:GetBucketLocation",
              + "s3:ListBucket",
              + "s3:ListBucketMultipartUploads",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "S3BucketLevel"
        }
      + statement {
          + actions   = [
              + "s3:AbortMultipartUpload",
              + "s3:GetObject",
              + "s3:PutObject",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "S3ObjectsUnderIngestaPrefixes"
        }
      + statement {
          + actions   = [
              + "logs:PutLogEvents",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "WriteDeliveryLogs"
        }
    }

  # module.kinesis.aws_cloudwatch_log_group.firehose will be created
  + resource "aws_cloudwatch_log_group" "firehose" {
      + arn                         = (known after apply)
      + deletion_protection_enabled = (known after apply)
      + id                          = (known after apply)
      + log_group_class             = (known after apply)
      + name                        = "/aws/kinesisfirehose/pulso-dev-ingesta-bronze"
      + name_prefix                 = (known after apply)
      + region                      = "us-east-1"
      + retention_in_days           = 7
      + skip_destroy                = false
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.kinesis.aws_cloudwatch_log_stream.firehose_s3 will be created
  + resource "aws_cloudwatch_log_stream" "firehose_s3" {
      + arn            = (known after apply)
      + id             = (known after apply)
      + log_group_name = "/aws/kinesisfirehose/pulso-dev-ingesta-bronze"
      + name           = "S3Delivery"
      + region         = "us-east-1"
    }

  # module.kinesis.aws_cloudwatch_metric_alarm.read_throughput_exceeded will be created
  + resource "aws_cloudwatch_metric_alarm" "read_throughput_exceeded" {
      + actions_enabled                       = true
      + alarm_description                     = "Los consumidores superan el limite de lectura del shard (2 MB/s o 5 lecturas/s por shard)."
      + alarm_name                            = "pulso-dev-ingesta-read-throughput-exceeded"
      + arn                                   = (known after apply)
      + comparison_operator                   = "GreaterThanThreshold"
      + dimensions                            = {
          + "StreamName" = "pulso-dev-ingesta"
        }
      + evaluate_low_sample_count_percentiles = (known after apply)
      + evaluation_periods                    = 1
      + id                                    = (known after apply)
      + metric_name                           = "ReadProvisionedThroughputExceeded"
      + namespace                             = "AWS/Kinesis"
      + period                                = 60
      + region                                = "us-east-1"
      + statistic                             = "Sum"
      + tags_all                              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + threshold                             = 0
      + treat_missing_data                    = "notBreaching"
    }

  # module.kinesis.aws_cloudwatch_metric_alarm.write_throughput_exceeded will be created
  + resource "aws_cloudwatch_metric_alarm" "write_throughput_exceeded" {
      + actions_enabled                       = true
      + alarm_description                     = "Hay escrituras rechazadas por superar el throughput provisionado (1 MB/s o 1000 registros/s por shard). Suele indicar hot shard o falta de shards."
      + alarm_name                            = "pulso-dev-ingesta-write-throughput-exceeded"
      + arn                                   = (known after apply)
      + comparison_operator                   = "GreaterThanThreshold"
      + dimensions                            = {
          + "StreamName" = "pulso-dev-ingesta"
        }
      + evaluate_low_sample_count_percentiles = (known after apply)
      + evaluation_periods                    = 1
      + id                                    = (known after apply)
      + metric_name                           = "WriteProvisionedThroughputExceeded"
      + namespace                             = "AWS/Kinesis"
      + period                                = 60
      + region                                = "us-east-1"
      + statistic                             = "Sum"
      + tags_all                              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + threshold                             = 0
      + treat_missing_data                    = "notBreaching"
    }

  # module.kinesis.aws_iam_role.firehose will be created
  + resource "aws_iam_role" "firehose" {
      + arn                   = (known after apply)
      + assume_role_policy    = jsonencode(
            {
              + Statement = [
                  + {
                      + Action    = "sts:AssumeRole"
                      + Effect    = "Allow"
                      + Principal = {
                          + Service = "firehose.amazonaws.com"
                        }
                      + Sid       = "FirehoseAssumeRole"
                    },
                ]
              + Version   = "2012-10-17"
            }
        )
      + create_date           = (known after apply)
      + description           = "Rol de Firehose: lee del stream de ingesta y escribe en S3 bronze."
      + force_detach_policies = false
      + id                    = (known after apply)
      + managed_policy_arns   = (known after apply)
      + max_session_duration  = 3600
      + name                  = "pulso-dev-rol-firehose"
      + name_prefix           = (known after apply)
      + path                  = "/"
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id             = (known after apply)

      + inline_policy (known after apply)
    }

  # module.kinesis.aws_iam_role_policy.firehose will be created
  + resource "aws_iam_role_policy" "firehose" {
      + id          = (known after apply)
      + name        = "pulso-dev-firehose-ingesta"
      + name_prefix = (known after apply)
      + policy      = (known after apply)
      + role        = (known after apply)
    }

  # module.kinesis.aws_kinesis_firehose_delivery_stream.bronze will be created
  + resource "aws_kinesis_firehose_delivery_stream" "bronze" {
      + arn            = (known after apply)
      + destination    = "extended_s3"
      + destination_id = (known after apply)
      + id             = (known after apply)
      + name           = "pulso-dev-ingesta-bronze"
      + region         = "us-east-1"
      + tags           = {
          + "Name" = "pulso-dev-ingesta-bronze"
        }
      + tags_all       = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-ingesta-bronze"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + version_id     = (known after apply)

      + extended_s3_configuration {
          + bucket_arn          = (known after apply)
          + buffering_interval  = 60
          + buffering_size      = 5
          + compression_format  = "UNCOMPRESSED"
          + custom_time_zone    = "UTC"
          + error_output_prefix = "ingesta-errores/!{firehose:error-output-type}/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/"
          + prefix              = "ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/"
          + role_arn            = (known after apply)
          + s3_backup_mode      = "Disabled"

          + cloudwatch_logging_options {
              + enabled         = true
              + log_group_name  = "/aws/kinesisfirehose/pulso-dev-ingesta-bronze"
              + log_stream_name = "S3Delivery"
            }
        }

      + kinesis_source_configuration {
          + kinesis_stream_arn = (known after apply)
          + role_arn           = (known after apply)
        }
    }

  # module.kinesis.aws_kinesis_stream.this will be created
  + resource "aws_kinesis_stream" "this" {
      + arn                       = (known after apply)
      + encryption_type           = "KMS"
      + enforce_consumer_deletion = false
      + id                        = (known after apply)
      + kms_key_id                = (known after apply)
      + max_record_size_in_kib    = (known after apply)
      + name                      = "pulso-dev-ingesta"
      + region                    = "us-east-1"
      + retention_period          = 24
      + shard_count               = 2
      + shard_level_metrics       = [
          + "IncomingBytes",
          + "IncomingRecords",
          + "OutgoingBytes",
          + "OutgoingRecords",
          + "ReadProvisionedThroughputExceeded",
          + "WriteProvisionedThroughputExceeded",
        ]
      + tags                      = {
          + "Name" = "pulso-dev-ingesta"
        }
      + tags_all                  = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-ingesta"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }

      + stream_mode_details {
          + stream_mode = "PROVISIONED"
        }
    }

  # module.kinesis.aws_kms_alias.stream will be created
  + resource "aws_kms_alias" "stream" {
      + arn            = (known after apply)
      + id             = (known after apply)
      + name           = "alias/pulso-dev-ingesta"
      + name_prefix    = (known after apply)
      + region         = "us-east-1"
      + target_key_arn = (known after apply)
      + target_key_id  = (known after apply)
    }

  # module.kinesis.aws_kms_key.stream will be created
  + resource "aws_kms_key" "stream" {
      + arn                                = (known after apply)
      + bypass_policy_lockout_safety_check = false
      + customer_master_key_spec           = "SYMMETRIC_DEFAULT"
      + deletion_window_in_days            = 7
      + description                        = "Clave KMS para cifrar el stream pulso-dev-ingesta"
      + enable_key_rotation                = true
      + id                                 = (known after apply)
      + is_enabled                         = true
      + key_id                             = (known after apply)
      + key_usage                          = "ENCRYPT_DECRYPT"
      + multi_region                       = (known after apply)
      + policy                             = (known after apply)
      + region                             = "us-east-1"
      + rotation_period_in_days            = (known after apply)
      + tags_all                           = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.network.data.aws_iam_policy_document.s3_endpoint will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "s3_endpoint" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "s3:GetBucketLocation",
              + "s3:ListBucket",
              + "s3:ListBucketMultipartUploads",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "NivelBucketSoloProyecto"

          + principals {
              + identifiers = [
                  + "*",
                ]
              + type        = "*"
            }
        }
      + statement {
          + actions   = [
              + "s3:AbortMultipartUpload",
              + "s3:GetObject",
              + "s3:PutObject",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "NivelObjetoSoloProyecto"

          + principals {
              + identifiers = [
                  + "*",
                ]
              + type        = "*"
            }
        }
    }

  # module.network.aws_route_table.private will be created
  + resource "aws_route_table" "private" {
      + arn              = (known after apply)
      + id               = (known after apply)
      + owner_id         = (known after apply)
      + propagating_vgws = (known after apply)
      + region           = "us-east-1"
      + route            = (known after apply)
      + tags             = {
          + "Name" = "pulso-dev-rt-privada"
        }
      + tags_all         = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-rt-privada"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + vpc_id           = (known after apply)
    }

  # module.network.aws_route_table_association.private["us-east-1a"] will be created
  + resource "aws_route_table_association" "private" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network.aws_route_table_association.private["us-east-1b"] will be created
  + resource "aws_route_table_association" "private" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network.aws_subnet.private["us-east-1a"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1a"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.20.1.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Name" = "pulso-dev-priv-us-east-1a"
          + "Tier" = "private"
        }
      + tags_all                                       = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-priv-us-east-1a"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
          + "Tier"        = "private"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network.aws_subnet.private["us-east-1b"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1b"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.20.2.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Name" = "pulso-dev-priv-us-east-1b"
          + "Tier" = "private"
        }
      + tags_all                                       = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-priv-us-east-1b"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
          + "Tier"        = "private"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network.aws_vpc.this will be created
  + resource "aws_vpc" "this" {
      + arn                                  = (known after apply)
      + cidr_block                           = "10.20.0.0/16"
      + default_network_acl_id               = (known after apply)
      + default_route_table_id               = (known after apply)
      + default_security_group_id            = (known after apply)
      + dhcp_options_id                      = (known after apply)
      + enable_dns_hostnames                 = true
      + enable_dns_support                   = true
      + enable_network_address_usage_metrics = (known after apply)
      + id                                   = (known after apply)
      + instance_tenancy                     = "default"
      + ipv6_association_id                  = (known after apply)
      + ipv6_cidr_block                      = (known after apply)
      + ipv6_cidr_block_network_border_group = (known after apply)
      + main_route_table_id                  = (known after apply)
      + network_firewall_association         = (known after apply)
      + owner_id                             = (known after apply)
      + region                               = "us-east-1"
      + tags                                 = {
          + "Name" = "pulso-dev-vpc-datos"
        }
      + tags_all                             = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-vpc-datos"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.network.aws_vpc_endpoint.s3 will be created
  + resource "aws_vpc_endpoint" "s3" {
      + arn                   = (known after apply)
      + cidr_blocks           = (known after apply)
      + dns_entry             = (known after apply)
      + id                    = (known after apply)
      + ip_address_type       = (known after apply)
      + network_interface_ids = (known after apply)
      + owner_id              = (known after apply)
      + policy                = (known after apply)
      + prefix_list_id        = (known after apply)
      + private_dns_enabled   = (known after apply)
      + region                = "us-east-1"
      + requester_managed     = (known after apply)
      + route_table_ids       = (known after apply)
      + security_group_ids    = (known after apply)
      + service_name          = "com.amazonaws.us-east-1.s3"
      + service_region        = (known after apply)
      + state                 = (known after apply)
      + subnet_ids            = (known after apply)
      + tags                  = {
          + "Name" = "pulso-dev-vpce-s3"
        }
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-vpce-s3"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + vpc_endpoint_type     = "Gateway"
      + vpc_id                = (known after apply)

      + dns_options (known after apply)

      + subnet_configuration (known after apply)
    }

Plan: 35 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + auditoria_role_arn     = (known after apply)
  + bucket_arns            = {
      + bronze = (known after apply)
      + gold   = (known after apply)
      + silver = (known after apply)
    }
  + firehose_name          = "pulso-dev-ingesta-bronze"
  + firehose_role_arn      = (known after apply)
  + kinesis_stream_name    = "pulso-dev-ingesta"
  + private_subnet_ids     = {
      + us-east-1a = (known after apply)
      + us-east-1b = (known after apply)
    }
  + procesamiento_role_arn = (known after apply)
  + s3_endpoint_id         = (known after apply)
  + vpc_id                 = (known after apply)

─────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't
guarantee to take exactly these actions if you run "terraform apply" now.
```

## 2. tflocal apply (environments/dev)
```

Warning: Deprecated Parameter

The parameter "dynamodb_table" is deprecated. Use parameter "use_lockfile"
instead.
module.kinesis.data.aws_iam_policy_document.firehose_assume: Reading...
module.identity.data.aws_iam_policy_document.procesamiento_trust: Reading...
module.identity.data.aws_caller_identity.current: Reading...
module.identity.data.aws_iam_policy_document.procesamiento_trust: Read complete after 0s [id=1237821689]
module.kinesis.data.aws_iam_policy_document.firehose_assume: Read complete after 0s [id=448001158]
module.identity.data.aws_caller_identity.current: Read complete after 0s [id=000000000000]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create
 <= read (data resources)

Terraform will perform the following actions:

  # aws_iam_user.auditor will be created
  + resource "aws_iam_user" "auditor" {
      + arn           = (known after apply)
      + force_destroy = false
      + id            = (known after apply)
      + name          = "pulso-dev-auditor"
      + path          = "/"
      + tags_all      = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id     = (known after apply)
    }

  # module.data_lake.aws_s3_bucket.data_lake["bronze"] will be created
  + resource "aws_s3_bucket" "data_lake" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-dev-bronze"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = true
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags                        = {
          + "Layer" = "bronze"
        }
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "Layer"       = "bronze"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # module.data_lake.aws_s3_bucket.data_lake["gold"] will be created
  + resource "aws_s3_bucket" "data_lake" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-dev-gold"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = true
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags                        = {
          + "Layer" = "gold"
        }
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "Layer"       = "gold"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # module.data_lake.aws_s3_bucket.data_lake["silver"] will be created
  + resource "aws_s3_bucket" "data_lake" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "pulso-dev-silver"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = true
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-1"
      + request_payer               = (known after apply)
      + tags                        = {
          + "Layer" = "silver"
        }
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "Layer"       = "silver"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # module.data_lake.aws_s3_bucket_public_access_block.security["bronze"] will be created
  + resource "aws_s3_bucket_public_access_block" "security" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # module.data_lake.aws_s3_bucket_public_access_block.security["gold"] will be created
  + resource "aws_s3_bucket_public_access_block" "security" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # module.data_lake.aws_s3_bucket_public_access_block.security["silver"] will be created
  + resource "aws_s3_bucket_public_access_block" "security" {
      + block_public_acls       = true
      + block_public_policy     = true
      + bucket                  = (known after apply)
      + id                      = (known after apply)
      + ignore_public_acls      = true
      + region                  = "us-east-1"
      + restrict_public_buckets = true
    }

  # module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["bronze"] will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["gold"] will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["silver"] will be created
  + resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + rule {
          + blocked_encryption_types = (known after apply)
          + bucket_key_enabled       = (known after apply)

          + apply_server_side_encryption_by_default {
              + kms_master_key_id = (known after apply)
              + sse_algorithm     = "AES256"
            }
        }
    }

  # module.data_lake.aws_s3_bucket_versioning.versioning["bronze"] will be created
  + resource "aws_s3_bucket_versioning" "versioning" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

  # module.data_lake.aws_s3_bucket_versioning.versioning["silver"] will be created
  + resource "aws_s3_bucket_versioning" "versioning" {
      + bucket = (known after apply)
      + id     = (known after apply)
      + region = "us-east-1"

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

  # module.identity.data.aws_iam_policy_document.auditoria_lectura will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "auditoria_lectura" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "s3:GetBucketLocation",
              + "s3:GetBucketPolicy",
              + "s3:GetBucketPublicAccessBlock",
              + "s3:GetBucketVersioning",
              + "s3:GetEncryptionConfiguration",
              + "s3:ListBucket",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "LeerConfigBucketsDelProyecto"
        }
      + statement {
          + actions   = [
              + "ec2:DescribeInternetGateways",
              + "ec2:DescribeRouteTables",
              + "ec2:DescribeSubnets",
              + "ec2:DescribeVpcEndpoints",
              + "ec2:DescribeVpcs",
            ]
          + effect    = "Allow"
          + resources = [
              + "*",
            ]
          + sid       = "DescribirRed"
        }
      + statement {
          + actions   = [
              + "iam:GetRole",
              + "iam:GetRolePolicy",
              + "iam:ListAttachedRolePolicies",
              + "iam:ListRolePolicies",
            ]
          + effect    = "Allow"
          + resources = [
              + "arn:aws:iam::000000000000:role/pulso-dev-*",
            ]
          + sid       = "LeerRolesDelProyecto"
        }
      + statement {
          + actions   = [
              + "iam:GetPolicy",
              + "iam:GetPolicyVersion",
              + "iam:ListPolicyVersions",
            ]
          + effect    = "Allow"
          + resources = [
              + "arn:aws:iam::000000000000:policy/pulso-dev-*",
            ]
          + sid       = "LeerPoliticasDelProyecto"
        }
    }

  # module.identity.data.aws_iam_policy_document.auditoria_trust will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "auditoria_trust" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions = [
              + "sts:AssumeRole",
            ]

          + principals {
              + identifiers = [
                  + (known after apply),
                ]
              + type        = "AWS"
            }
        }
    }

  # module.identity.data.aws_iam_policy_document.procesamiento_s3 will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "procesamiento_s3" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "s3:ListBucket",
            ]
          + resources = [
              + (known after apply),
            ]
          + sid       = "ListarSoloPrefijo"

          + condition {
              + test     = "StringLike"
              + values   = [
                  + "eventos/*",
                ]
              + variable = "s3:prefix"
            }
        }
      + statement {
          + actions   = [
              + "s3:GetObject",
              + "s3:PutObject",
            ]
          + resources = [
              + (known after apply),
            ]
          + sid       = "LeerEscribirPrefijo"
        }
    }

  # module.identity.aws_iam_policy.auditoria_lectura will be created
  + resource "aws_iam_policy" "auditoria_lectura" {
      + arn              = (known after apply)
      + attachment_count = (known after apply)
      + description      = "Solo lectura: configuración de buckets, red y roles del proyecto."
      + id               = (known after apply)
      + name             = "pulso-dev-auditoria-lectura"
      + name_prefix      = (known after apply)
      + path             = "/"
      + policy           = (known after apply)
      + policy_id        = (known after apply)
      + tags_all         = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.identity.aws_iam_policy.procesamiento_s3 will be created
  + resource "aws_iam_policy" "procesamiento_s3" {
      + arn              = (known after apply)
      + attachment_count = (known after apply)
      + description      = "Mínimo privilegio: lectura/escritura sobre un único prefijo del data lake"
      + id               = (known after apply)
      + name             = "pulso-dev-procesamiento-s3"
      + name_prefix      = (known after apply)
      + path             = "/"
      + policy           = (known after apply)
      + policy_id        = (known after apply)
      + tags_all         = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.identity.aws_iam_role.auditoria will be created
  + resource "aws_iam_role" "auditoria" {
      + arn                   = (known after apply)
      + assume_role_policy    = (known after apply)
      + create_date           = (known after apply)
      + description           = "Solo lectura para auditoría del plano de control."
      + force_detach_policies = false
      + id                    = (known after apply)
      + managed_policy_arns   = (known after apply)
      + max_session_duration  = 3600
      + name                  = "pulso-dev-rol-auditoria"
      + name_prefix           = (known after apply)
      + path                  = "/"
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id             = (known after apply)

      + inline_policy (known after apply)
    }

  # module.identity.aws_iam_role.procesamiento will be created
  + resource "aws_iam_role" "procesamiento" {
      + arn                   = (known after apply)
      + assume_role_policy    = jsonencode(
            {
              + Statement = [
                  + {
                      + Action    = "sts:AssumeRole"
                      + Effect    = "Allow"
                      + Principal = {
                          + Service = [
                              + "lambda.amazonaws.com",
                              + "kinesisanalytics.amazonaws.com",
                            ]
                        }
                    },
                ]
              + Version   = "2012-10-17"
            }
        )
      + create_date           = (known after apply)
      + force_detach_policies = false
      + id                    = (known after apply)
      + managed_policy_arns   = (known after apply)
      + max_session_duration  = 3600
      + name                  = "pulso-dev-rol-procesamiento"
      + name_prefix           = (known after apply)
      + path                  = "/"
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id             = (known after apply)

      + inline_policy (known after apply)
    }

  # module.identity.aws_iam_role_policy_attachment.auditoria will be created
  + resource "aws_iam_role_policy_attachment" "auditoria" {
      + id         = (known after apply)
      + policy_arn = (known after apply)
      + role       = "pulso-dev-rol-auditoria"
    }

  # module.identity.aws_iam_role_policy_attachment.procesamiento_s3 will be created
  + resource "aws_iam_role_policy_attachment" "procesamiento_s3" {
      + id         = (known after apply)
      + policy_arn = (known after apply)
      + role       = "pulso-dev-rol-procesamiento"
    }

  # module.kinesis.data.aws_iam_policy_document.firehose will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "firehose" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "kinesis:DescribeStream",
              + "kinesis:DescribeStreamSummary",
              + "kinesis:GetRecords",
              + "kinesis:GetShardIterator",
              + "kinesis:ListShards",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "ReadFromKinesisStream"
        }
      + statement {
          + actions   = [
              + "kms:Decrypt",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "DecryptStreamWithKms"
        }
      + statement {
          + actions   = [
              + "s3:GetBucketLocation",
              + "s3:ListBucket",
              + "s3:ListBucketMultipartUploads",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "S3BucketLevel"
        }
      + statement {
          + actions   = [
              + "s3:AbortMultipartUpload",
              + "s3:GetObject",
              + "s3:PutObject",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "S3ObjectsUnderIngestaPrefixes"
        }
      + statement {
          + actions   = [
              + "logs:PutLogEvents",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
            ]
          + sid       = "WriteDeliveryLogs"
        }
    }

  # module.kinesis.aws_cloudwatch_log_group.firehose will be created
  + resource "aws_cloudwatch_log_group" "firehose" {
      + arn                         = (known after apply)
      + deletion_protection_enabled = (known after apply)
      + id                          = (known after apply)
      + log_group_class             = (known after apply)
      + name                        = "/aws/kinesisfirehose/pulso-dev-ingesta-bronze"
      + name_prefix                 = (known after apply)
      + region                      = "us-east-1"
      + retention_in_days           = 7
      + skip_destroy                = false
      + tags_all                    = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.kinesis.aws_cloudwatch_log_stream.firehose_s3 will be created
  + resource "aws_cloudwatch_log_stream" "firehose_s3" {
      + arn            = (known after apply)
      + id             = (known after apply)
      + log_group_name = "/aws/kinesisfirehose/pulso-dev-ingesta-bronze"
      + name           = "S3Delivery"
      + region         = "us-east-1"
    }

  # module.kinesis.aws_cloudwatch_metric_alarm.read_throughput_exceeded will be created
  + resource "aws_cloudwatch_metric_alarm" "read_throughput_exceeded" {
      + actions_enabled                       = true
      + alarm_description                     = "Los consumidores superan el limite de lectura del shard (2 MB/s o 5 lecturas/s por shard)."
      + alarm_name                            = "pulso-dev-ingesta-read-throughput-exceeded"
      + arn                                   = (known after apply)
      + comparison_operator                   = "GreaterThanThreshold"
      + dimensions                            = {
          + "StreamName" = "pulso-dev-ingesta"
        }
      + evaluate_low_sample_count_percentiles = (known after apply)
      + evaluation_periods                    = 1
      + id                                    = (known after apply)
      + metric_name                           = "ReadProvisionedThroughputExceeded"
      + namespace                             = "AWS/Kinesis"
      + period                                = 60
      + region                                = "us-east-1"
      + statistic                             = "Sum"
      + tags_all                              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + threshold                             = 0
      + treat_missing_data                    = "notBreaching"
    }

  # module.kinesis.aws_cloudwatch_metric_alarm.write_throughput_exceeded will be created
  + resource "aws_cloudwatch_metric_alarm" "write_throughput_exceeded" {
      + actions_enabled                       = true
      + alarm_description                     = "Hay escrituras rechazadas por superar el throughput provisionado (1 MB/s o 1000 registros/s por shard). Suele indicar hot shard o falta de shards."
      + alarm_name                            = "pulso-dev-ingesta-write-throughput-exceeded"
      + arn                                   = (known after apply)
      + comparison_operator                   = "GreaterThanThreshold"
      + dimensions                            = {
          + "StreamName" = "pulso-dev-ingesta"
        }
      + evaluate_low_sample_count_percentiles = (known after apply)
      + evaluation_periods                    = 1
      + id                                    = (known after apply)
      + metric_name                           = "WriteProvisionedThroughputExceeded"
      + namespace                             = "AWS/Kinesis"
      + period                                = 60
      + region                                = "us-east-1"
      + statistic                             = "Sum"
      + tags_all                              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + threshold                             = 0
      + treat_missing_data                    = "notBreaching"
    }

  # module.kinesis.aws_iam_role.firehose will be created
  + resource "aws_iam_role" "firehose" {
      + arn                   = (known after apply)
      + assume_role_policy    = jsonencode(
            {
              + Statement = [
                  + {
                      + Action    = "sts:AssumeRole"
                      + Effect    = "Allow"
                      + Principal = {
                          + Service = "firehose.amazonaws.com"
                        }
                      + Sid       = "FirehoseAssumeRole"
                    },
                ]
              + Version   = "2012-10-17"
            }
        )
      + create_date           = (known after apply)
      + description           = "Rol de Firehose: lee del stream de ingesta y escribe en S3 bronze."
      + force_detach_policies = false
      + id                    = (known after apply)
      + managed_policy_arns   = (known after apply)
      + max_session_duration  = 3600
      + name                  = "pulso-dev-rol-firehose"
      + name_prefix           = (known after apply)
      + path                  = "/"
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + unique_id             = (known after apply)

      + inline_policy (known after apply)
    }

  # module.kinesis.aws_iam_role_policy.firehose will be created
  + resource "aws_iam_role_policy" "firehose" {
      + id          = (known after apply)
      + name        = "pulso-dev-firehose-ingesta"
      + name_prefix = (known after apply)
      + policy      = (known after apply)
      + role        = (known after apply)
    }

  # module.kinesis.aws_kinesis_firehose_delivery_stream.bronze will be created
  + resource "aws_kinesis_firehose_delivery_stream" "bronze" {
      + arn            = (known after apply)
      + destination    = "extended_s3"
      + destination_id = (known after apply)
      + id             = (known after apply)
      + name           = "pulso-dev-ingesta-bronze"
      + region         = "us-east-1"
      + tags           = {
          + "Name" = "pulso-dev-ingesta-bronze"
        }
      + tags_all       = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-ingesta-bronze"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + version_id     = (known after apply)

      + extended_s3_configuration {
          + bucket_arn          = (known after apply)
          + buffering_interval  = 60
          + buffering_size      = 5
          + compression_format  = "UNCOMPRESSED"
          + custom_time_zone    = "UTC"
          + error_output_prefix = "ingesta-errores/!{firehose:error-output-type}/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/"
          + prefix              = "ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/"
          + role_arn            = (known after apply)
          + s3_backup_mode      = "Disabled"

          + cloudwatch_logging_options {
              + enabled         = true
              + log_group_name  = "/aws/kinesisfirehose/pulso-dev-ingesta-bronze"
              + log_stream_name = "S3Delivery"
            }
        }

      + kinesis_source_configuration {
          + kinesis_stream_arn = (known after apply)
          + role_arn           = (known after apply)
        }
    }

  # module.kinesis.aws_kinesis_stream.this will be created
  + resource "aws_kinesis_stream" "this" {
      + arn                       = (known after apply)
      + encryption_type           = "KMS"
      + enforce_consumer_deletion = false
      + id                        = (known after apply)
      + kms_key_id                = (known after apply)
      + max_record_size_in_kib    = (known after apply)
      + name                      = "pulso-dev-ingesta"
      + region                    = "us-east-1"
      + retention_period          = 24
      + shard_count               = 2
      + shard_level_metrics       = [
          + "IncomingBytes",
          + "IncomingRecords",
          + "OutgoingBytes",
          + "OutgoingRecords",
          + "ReadProvisionedThroughputExceeded",
          + "WriteProvisionedThroughputExceeded",
        ]
      + tags                      = {
          + "Name" = "pulso-dev-ingesta"
        }
      + tags_all                  = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-ingesta"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }

      + stream_mode_details {
          + stream_mode = "PROVISIONED"
        }
    }

  # module.kinesis.aws_kms_alias.stream will be created
  + resource "aws_kms_alias" "stream" {
      + arn            = (known after apply)
      + id             = (known after apply)
      + name           = "alias/pulso-dev-ingesta"
      + name_prefix    = (known after apply)
      + region         = "us-east-1"
      + target_key_arn = (known after apply)
      + target_key_id  = (known after apply)
    }

  # module.kinesis.aws_kms_key.stream will be created
  + resource "aws_kms_key" "stream" {
      + arn                                = (known after apply)
      + bypass_policy_lockout_safety_check = false
      + customer_master_key_spec           = "SYMMETRIC_DEFAULT"
      + deletion_window_in_days            = 7
      + description                        = "Clave KMS para cifrar el stream pulso-dev-ingesta"
      + enable_key_rotation                = true
      + id                                 = (known after apply)
      + is_enabled                         = true
      + key_id                             = (known after apply)
      + key_usage                          = "ENCRYPT_DECRYPT"
      + multi_region                       = (known after apply)
      + policy                             = (known after apply)
      + region                             = "us-east-1"
      + rotation_period_in_days            = (known after apply)
      + tags_all                           = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.network.data.aws_iam_policy_document.s3_endpoint will be read during apply
  # (config refers to values not yet known)
 <= data "aws_iam_policy_document" "s3_endpoint" {
      + id            = (known after apply)
      + json          = (known after apply)
      + minified_json = (known after apply)

      + statement {
          + actions   = [
              + "s3:GetBucketLocation",
              + "s3:ListBucket",
              + "s3:ListBucketMultipartUploads",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "NivelBucketSoloProyecto"

          + principals {
              + identifiers = [
                  + "*",
                ]
              + type        = "*"
            }
        }
      + statement {
          + actions   = [
              + "s3:AbortMultipartUpload",
              + "s3:GetObject",
              + "s3:PutObject",
            ]
          + effect    = "Allow"
          + resources = [
              + (known after apply),
              + (known after apply),
              + (known after apply),
            ]
          + sid       = "NivelObjetoSoloProyecto"

          + principals {
              + identifiers = [
                  + "*",
                ]
              + type        = "*"
            }
        }
    }

  # module.network.aws_route_table.private will be created
  + resource "aws_route_table" "private" {
      + arn              = (known after apply)
      + id               = (known after apply)
      + owner_id         = (known after apply)
      + propagating_vgws = (known after apply)
      + region           = "us-east-1"
      + route            = (known after apply)
      + tags             = {
          + "Name" = "pulso-dev-rt-privada"
        }
      + tags_all         = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-rt-privada"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + vpc_id           = (known after apply)
    }

  # module.network.aws_route_table_association.private["us-east-1a"] will be created
  + resource "aws_route_table_association" "private" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network.aws_route_table_association.private["us-east-1b"] will be created
  + resource "aws_route_table_association" "private" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network.aws_subnet.private["us-east-1a"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1a"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.20.1.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Name" = "pulso-dev-priv-us-east-1a"
          + "Tier" = "private"
        }
      + tags_all                                       = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-priv-us-east-1a"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
          + "Tier"        = "private"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network.aws_subnet.private["us-east-1b"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1b"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.20.2.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Name" = "pulso-dev-priv-us-east-1b"
          + "Tier" = "private"
        }
      + tags_all                                       = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-priv-us-east-1b"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
          + "Tier"        = "private"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network.aws_vpc.this will be created
  + resource "aws_vpc" "this" {
      + arn                                  = (known after apply)
      + cidr_block                           = "10.20.0.0/16"
      + default_network_acl_id               = (known after apply)
      + default_route_table_id               = (known after apply)
      + default_security_group_id            = (known after apply)
      + dhcp_options_id                      = (known after apply)
      + enable_dns_hostnames                 = true
      + enable_dns_support                   = true
      + enable_network_address_usage_metrics = (known after apply)
      + id                                   = (known after apply)
      + instance_tenancy                     = "default"
      + ipv6_association_id                  = (known after apply)
      + ipv6_cidr_block                      = (known after apply)
      + ipv6_cidr_block_network_border_group = (known after apply)
      + main_route_table_id                  = (known after apply)
      + network_firewall_association         = (known after apply)
      + owner_id                             = (known after apply)
      + region                               = "us-east-1"
      + tags                                 = {
          + "Name" = "pulso-dev-vpc-datos"
        }
      + tags_all                             = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-vpc-datos"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
    }

  # module.network.aws_vpc_endpoint.s3 will be created
  + resource "aws_vpc_endpoint" "s3" {
      + arn                   = (known after apply)
      + cidr_blocks           = (known after apply)
      + dns_entry             = (known after apply)
      + id                    = (known after apply)
      + ip_address_type       = (known after apply)
      + network_interface_ids = (known after apply)
      + owner_id              = (known after apply)
      + policy                = (known after apply)
      + prefix_list_id        = (known after apply)
      + private_dns_enabled   = (known after apply)
      + region                = "us-east-1"
      + requester_managed     = (known after apply)
      + route_table_ids       = (known after apply)
      + security_group_ids    = (known after apply)
      + service_name          = "com.amazonaws.us-east-1.s3"
      + service_region        = (known after apply)
      + state                 = (known after apply)
      + subnet_ids            = (known after apply)
      + tags                  = {
          + "Name" = "pulso-dev-vpce-s3"
        }
      + tags_all              = {
          + "CostCenter"  = "CC-1042"
          + "Environment" = "dev"
          + "ManagedBy"   = "terraform"
          + "Name"        = "pulso-dev-vpce-s3"
          + "Owner"       = "equipo-data-eng"
          + "Project"     = "pulso-plataforma-datos"
        }
      + vpc_endpoint_type     = "Gateway"
      + vpc_id                = (known after apply)

      + dns_options (known after apply)

      + subnet_configuration (known after apply)
    }

Plan: 35 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + auditoria_role_arn     = (known after apply)
  + bucket_arns            = {
      + bronze = (known after apply)
      + gold   = (known after apply)
      + silver = (known after apply)
    }
  + firehose_name          = "pulso-dev-ingesta-bronze"
  + firehose_role_arn      = (known after apply)
  + kinesis_stream_name    = "pulso-dev-ingesta"
  + private_subnet_ids     = {
      + us-east-1a = (known after apply)
      + us-east-1b = (known after apply)
    }
  + procesamiento_role_arn = (known after apply)
  + s3_endpoint_id         = (known after apply)
  + vpc_id                 = (known after apply)
aws_iam_user.auditor: Creating...
module.kinesis.aws_cloudwatch_log_group.firehose: Creating...
module.kinesis.aws_kms_key.stream: Creating...
module.kinesis.aws_iam_role.firehose: Creating...
module.network.aws_vpc.this: Creating...
module.identity.aws_iam_role.procesamiento: Creating...
module.data_lake.aws_s3_bucket.data_lake["bronze"]: Creating...
module.data_lake.aws_s3_bucket.data_lake["gold"]: Creating...
module.data_lake.aws_s3_bucket.data_lake["silver"]: Creating...
module.data_lake.aws_s3_bucket.data_lake["gold"]: Creation complete after 1s [id=pulso-dev-gold]
module.data_lake.aws_s3_bucket.data_lake["bronze"]: Creation complete after 1s [id=pulso-dev-bronze]
aws_iam_user.auditor: Creation complete after 1s [id=pulso-dev-auditor]
module.identity.data.aws_iam_policy_document.auditoria_trust: Reading...
module.identity.data.aws_iam_policy_document.auditoria_trust: Read complete after 0s [id=637163982]
module.identity.aws_iam_role.auditoria: Creating...
module.data_lake.aws_s3_bucket.data_lake["silver"]: Creation complete after 1s [id=pulso-dev-silver]
module.data_lake.aws_s3_bucket_public_access_block.security["bronze"]: Creating...
module.data_lake.aws_s3_bucket_versioning.versioning["bronze"]: Creating...
module.data_lake.aws_s3_bucket_versioning.versioning["silver"]: Creating...
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["gold"]: Creating...
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["gold"]: Creation complete after 0s [id=pulso-dev-gold]
module.data_lake.aws_s3_bucket_public_access_block.security["silver"]: Creating...
module.identity.aws_iam_role.procesamiento: Creation complete after 1s [id=pulso-dev-rol-procesamiento]
module.data_lake.aws_s3_bucket_public_access_block.security["gold"]: Creating...
module.kinesis.aws_iam_role.firehose: Creation complete after 1s [id=pulso-dev-rol-firehose]
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["silver"]: Creating...
module.data_lake.aws_s3_bucket_public_access_block.security["bronze"]: Creation complete after 0s [id=pulso-dev-bronze]
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["bronze"]: Creating...
module.data_lake.aws_s3_bucket_public_access_block.security["silver"]: Creation complete after 0s [id=pulso-dev-silver]
module.identity.data.aws_iam_policy_document.procesamiento_s3: Reading...
module.identity.data.aws_iam_policy_document.procesamiento_s3: Read complete after 0s [id=3601482500]
module.identity.data.aws_iam_policy_document.auditoria_lectura: Reading...
module.identity.data.aws_iam_policy_document.auditoria_lectura: Read complete after 0s [id=4251645881]
module.identity.aws_iam_policy.procesamiento_s3: Creating...
module.data_lake.aws_s3_bucket_public_access_block.security["gold"]: Creation complete after 0s [id=pulso-dev-gold]
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["silver"]: Creation complete after 0s [id=pulso-dev-silver]
module.identity.aws_iam_policy.auditoria_lectura: Creating...
module.network.data.aws_iam_policy_document.s3_endpoint: Reading...
module.network.data.aws_iam_policy_document.s3_endpoint: Read complete after 0s [id=259688951]
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["bronze"]: Creation complete after 0s [id=pulso-dev-bronze]
module.identity.aws_iam_role.auditoria: Creation complete after 0s [id=pulso-dev-rol-auditoria]
module.identity.aws_iam_policy.auditoria_lectura: Creation complete after 0s [id=arn:aws:iam::000000000000:policy/pulso-dev-auditoria-lectura]
module.identity.aws_iam_role_policy_attachment.auditoria: Creating...
module.identity.aws_iam_policy.procesamiento_s3: Creation complete after 0s [id=arn:aws:iam::000000000000:policy/pulso-dev-procesamiento-s3]
module.identity.aws_iam_role_policy_attachment.procesamiento_s3: Creating...
module.identity.aws_iam_role_policy_attachment.auditoria: Creation complete after 1s [id=pulso-dev-rol-auditoria/arn:aws:iam::000000000000:policy/pulso-dev-auditoria-lectura]
module.identity.aws_iam_role_policy_attachment.procesamiento_s3: Creation complete after 1s [id=pulso-dev-rol-procesamiento/arn:aws:iam::000000000000:policy/pulso-dev-procesamiento-s3]
module.kinesis.aws_cloudwatch_log_group.firehose: Creation complete after 2s [id=/aws/kinesisfirehose/pulso-dev-ingesta-bronze]
module.kinesis.aws_cloudwatch_log_stream.firehose_s3: Creating...
module.kinesis.aws_cloudwatch_log_stream.firehose_s3: Creation complete after 0s [id=S3Delivery]
module.data_lake.aws_s3_bucket_versioning.versioning["bronze"]: Creation complete after 1s [id=pulso-dev-bronze]
module.data_lake.aws_s3_bucket_versioning.versioning["silver"]: Creation complete after 1s [id=pulso-dev-silver]
module.network.aws_vpc.this: Creation complete after 3s [id=vpc-99c2b4ecf2678b156]
module.network.aws_route_table.private: Creating...
module.network.aws_subnet.private["us-east-1b"]: Creating...
module.network.aws_subnet.private["us-east-1a"]: Creating...
module.network.aws_subnet.private["us-east-1b"]: Creation complete after 0s [id=subnet-99b5f94f459990e3d]
module.network.aws_subnet.private["us-east-1a"]: Creation complete after 0s [id=subnet-508132410f88052ec]
module.network.aws_route_table.private: Creation complete after 0s [id=rtb-fb3928fea4db797c7]
module.network.aws_route_table_association.private["us-east-1b"]: Creating...
module.network.aws_route_table_association.private["us-east-1a"]: Creating...
module.network.aws_vpc_endpoint.s3: Creating...
module.network.aws_route_table_association.private["us-east-1a"]: Creation complete after 0s [id=rtbassoc-fe8bacce568933c86]
module.network.aws_route_table_association.private["us-east-1b"]: Creation complete after 0s [id=rtbassoc-e59270381f12c7a69]
module.network.aws_vpc_endpoint.s3: Creation complete after 5s [id=vpce-d70717776999f4a6e]
module.kinesis.aws_kms_key.stream: Still creating... [00m10s elapsed]
module.kinesis.aws_kms_key.stream: Creation complete after 10s [id=c90ccb0f-f05b-41f7-ac0b-a62282eb1a19]
module.kinesis.aws_kms_alias.stream: Creating...
module.kinesis.aws_kinesis_stream.this: Creating...
module.kinesis.aws_kms_alias.stream: Creation complete after 1s [id=alias/pulso-dev-ingesta]
module.kinesis.aws_kinesis_stream.this: Still creating... [00m10s elapsed]
module.kinesis.aws_kinesis_stream.this: Still creating... [00m20s elapsed]
module.kinesis.aws_kinesis_stream.this: Still creating... [00m30s elapsed]
module.kinesis.aws_kinesis_stream.this: Still creating... [00m40s elapsed]
module.kinesis.aws_kinesis_stream.this: Creation complete after 41s [id=arn:aws:kinesis:us-east-1:000000000000:stream/pulso-dev-ingesta]
module.kinesis.data.aws_iam_policy_document.firehose: Reading...
module.kinesis.data.aws_iam_policy_document.firehose: Read complete after 0s [id=1893810290]
module.kinesis.aws_cloudwatch_metric_alarm.read_throughput_exceeded: Creating...
module.kinesis.aws_cloudwatch_metric_alarm.write_throughput_exceeded: Creating...
module.kinesis.aws_iam_role_policy.firehose: Creating...
module.kinesis.aws_iam_role_policy.firehose: Creation complete after 0s [id=pulso-dev-rol-firehose:pulso-dev-firehose-ingesta]
module.kinesis.aws_kinesis_firehose_delivery_stream.bronze: Creating...
module.kinesis.aws_cloudwatch_metric_alarm.read_throughput_exceeded: Creation complete after 0s [id=pulso-dev-ingesta-read-throughput-exceeded]
module.kinesis.aws_cloudwatch_metric_alarm.write_throughput_exceeded: Creation complete after 0s [id=pulso-dev-ingesta-write-throughput-exceeded]
module.kinesis.aws_kinesis_firehose_delivery_stream.bronze: Still creating... [00m10s elapsed]
module.kinesis.aws_kinesis_firehose_delivery_stream.bronze: Still creating... [00m20s elapsed]
module.kinesis.aws_kinesis_firehose_delivery_stream.bronze: Still creating... [00m30s elapsed]
module.kinesis.aws_kinesis_firehose_delivery_stream.bronze: Creation complete after 39s [id=arn:aws:firehose:us-east-1:000000000000:deliverystream/pulso-dev-ingesta-bronze]

Apply complete! Resources: 35 added, 0 changed, 0 destroyed.

Outputs:

auditoria_role_arn = "arn:aws:iam::000000000000:role/pulso-dev-rol-auditoria"
bucket_arns = {
  "bronze" = "arn:aws:s3:::pulso-dev-bronze"
  "gold" = "arn:aws:s3:::pulso-dev-gold"
  "silver" = "arn:aws:s3:::pulso-dev-silver"
}
firehose_name = "pulso-dev-ingesta-bronze"
firehose_role_arn = "arn:aws:iam::000000000000:role/pulso-dev-rol-firehose"
kinesis_stream_name = "pulso-dev-ingesta"
private_subnet_ids = {
  "us-east-1a" = "subnet-508132410f88052ec"
  "us-east-1b" = "subnet-99b5f94f459990e3d"
}
procesamiento_role_arn = "arn:aws:iam::000000000000:role/pulso-dev-rol-procesamiento"
s3_endpoint_id = "vpce-d70717776999f4a6e"
vpc_id = "vpc-99c2b4ecf2678b156"
```

## 3. aws ec2 describe-vpc-endpoints
```json
{
    "VpcEndpoints": [
        {
            "VpcEndpointId": "vpce-d70717776999f4a6e",
            "VpcEndpointType": "Gateway",
            "VpcId": "vpc-99c2b4ecf2678b156",
            "ServiceName": "com.amazonaws.us-east-1.s3",
            "State": "available",
            "PolicyDocument": "{\"Statement\": [{\"Action\": [\"s3:ListBucketMultipartUploads\", \"s3:ListBucket\", \"s3:GetBucketLocation\"], \"Effect\": \"Allow\", \"Principal\": \"*\", \"Resource\": [\"arn:aws:s3:::pulso-dev-silver\", \"arn:aws:s3:::pulso-dev-gold\", \"arn:aws:s3:::pulso-dev-bronze\"], \"Sid\": \"NivelBucketSoloProyecto\"}, {\"Action\": [\"s3:PutObject\", \"s3:GetObject\", \"s3:AbortMultipartUpload\"], \"Effect\": \"Allow\", \"Principal\": \"*\", \"Resource\": [\"arn:aws:s3:::pulso-dev-silver/*\", \"arn:aws:s3:::pulso-dev-gold/*\", \"arn:aws:s3:::pulso-dev-bronze/*\"], \"Sid\": \"NivelObjetoSoloProyecto\"}]}",
            "RouteTableIds": [
                "rtb-fb3928fea4db797c7"
            ],
            "SubnetIds": [],
            "Groups": [],
            "IpAddressType": "ipv4",
            "DnsOptions": {
                "DnsRecordIpType": "ipv4"
            },
            "PrivateDnsEnabled": false,
            "RequesterManaged": false,
            "NetworkInterfaceIds": [],
            "DnsEntries": [],
            "CreationTimestamp": "2026-12-13T17:14:14+00:00",
            "Tags": [
                {
                    "Key": "Environment",
                    "Value": "dev"
                },
                {
                    "Key": "ManagedBy",
                    "Value": "terraform"
                },
                {
                    "Key": "Owner",
                    "Value": "equipo-data-eng"
                },
                {
                    "Key": "Project",
                    "Value": "pulso-plataforma-datos"
                },
                {
                    "Key": "CostCenter",
                    "Value": "CC-1042"
                },
                {
                    "Key": "Name",
                    "Value": "pulso-dev-vpce-s3"
                }
            ],
            "OwnerId": "000000000000"
        }
    ]
}
```

## 4. aws dynamodb describe-table (tabla de locking creada por IaC)
```json
{
    "Table": {
        "AttributeDefinitions": [
            {
                "AttributeName": "LockID",
                "AttributeType": "S"
            }
        ],
        "TableName": "pulso-tflock-dev",
        "KeySchema": [
            {
                "AttributeName": "LockID",
                "KeyType": "HASH"
            }
        ],
        "TableStatus": "ACTIVE",
        "CreationDateTime": "2026-12-13T18:12:55+01:00",
        "ProvisionedThroughput": {
            "NumberOfDecreasesToday": 0,
            "ReadCapacityUnits": 0,
            "WriteCapacityUnits": 0
        },
        "TableSizeBytes": 123,
        "ItemCount": 1,
        "TableArn": "arn:aws:dynamodb:us-east-1:000000000000:table/pulso-tflock-dev",
        "TableId": "f7162f24-2f44-4e23-870b-11ed7028b005",
        "BillingModeSummary": {
            "BillingMode": "PAY_PER_REQUEST",
            "LastUpdateToPayPerRequestDateTime": "2026-12-13T18:12:55+01:00"
        },
        "DeletionProtectionEnabled": false,
        "WarmThroughput": {
            "ReadUnitsPerSecond": 12000,
            "WriteUnitsPerSecond": 4000,
            "Status": "ACTIVE"
        }
    }
}
```
