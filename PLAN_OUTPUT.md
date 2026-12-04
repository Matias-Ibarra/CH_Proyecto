# PLAN_OUTPUT

Salidas ejecutadas contra LocalStack (http://localhost:4566).

## 1. tflocal plan
```
tflocal : ============================================================================
En línea: 8 Carácter: 1
+ tflocal plan -no-color -input=false 2>&1 | Out-File -FilePath $out -A ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (===============...===============:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
 
  WARNING: 'tflocal' is deprecated. Use 'lstk terraform' instead.
============================================================================

  'tflocal' no longer receives updates.

  Get started with 'lstk', the new LocalStack CLI:
  https://docs.localstack.cloud/aws/developer-tools/running-localstack/lstk/

  Switch your scripts and CI workflows to 'lstk terraform':
  https://docs.localstack.cloud/aws/developer-tools/running-localstack/lstk/migration/#infrastructure-as-code

============================================================================

Continuing with 'tflocal'...

module.identity.data.aws_iam_policy_document.procesamiento_trust: Reading...
module.identity.data.aws_caller_identity.current: Reading...
module.identity.data.aws_iam_policy_document.procesamiento_trust: Read complete after 0s [id=1237821689]
module.identity.data.aws_caller_identity.current: Read complete after 0s [id=000000000000]
module.identity.data.aws_iam_policy_document.auditoria_trust: Reading...
module.identity.data.aws_iam_policy_document.auditoria_trust: Read complete after 0s [id=2705921516]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create
 <= read (data resources)

Terraform will perform the following actions:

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

  # module.identity.aws_iam_policy.procesamiento_s3 will be created
  + resource "aws_iam_policy" "procesamiento_s3" {
      + arn              = (known after apply)
      + attachment_count = (known after apply)
      + description      = "M├¡nimo privilegio: lectura/escritura sobre un ├║nico prefijo del data lake"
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
      + assume_role_policy    = jsonencode(
            {
              + Statement = [
                  + {
                      + Action    = "sts:AssumeRole"
                      + Effect    = "Allow"
                      + Principal = {
                          + AWS = "arn:aws:iam::000000000000:root"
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
      + policy_arn = "arn:aws:iam::aws:policy/SecurityAudit"
      + role       = "pulso-dev-rol-auditoria"
    }

  # module.identity.aws_iam_role_policy_attachment.procesamiento_s3 will be created
  + resource "aws_iam_role_policy_attachment" "procesamiento_s3" {
      + id         = (known after apply)
      + policy_arn = (known after apply)
      + role       = "pulso-dev-rol-procesamiento"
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

Plan: 23 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + auditoria_role_arn     = (known after apply)
  + bucket_arns            = {
      + bronze = (known after apply)
      + gold   = (known after apply)
      + silver = (known after apply)
    }
  + private_subnet_ids     = {
      + us-east-1a = (known after apply)
      + us-east-1b = (known after apply)
    }
  + procesamiento_role_arn = (known after apply)
  + s3_endpoint_id         = (known after apply)
  + vpc_id                 = (known after apply)

ÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇÔöÇ

Note: You didn't use the -out option to save this plan, so Terraform can't
guarantee to take exactly these actions if you run "terraform apply" now.
```

## 2. tflocal apply
```
tflocal : ============================================================================
En línea: 12 Carácter: 1
+ tflocal apply -no-color -input=false -auto-approve 2>&1 | Out-File -F ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (===============...===============:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
 
  WARNING: 'tflocal' is deprecated. Use 'lstk terraform' instead.
============================================================================

  'tflocal' no longer receives updates.

  Get started with 'lstk', the new LocalStack CLI:
  https://docs.localstack.cloud/aws/developer-tools/running-localstack/lstk/

  Switch your scripts and CI workflows to 'lstk terraform':
  https://docs.localstack.cloud/aws/developer-tools/running-localstack/lstk/migration/#infrastructure-as-code

============================================================================

Continuing with 'tflocal'...

module.identity.data.aws_iam_policy_document.procesamiento_trust: Reading...
module.identity.data.aws_caller_identity.current: Reading...
module.identity.data.aws_iam_policy_document.procesamiento_trust: Read complete after 0s [id=1237821689]
module.identity.data.aws_caller_identity.current: Read complete after 0s [id=000000000000]
module.identity.data.aws_iam_policy_document.auditoria_trust: Reading...
module.identity.data.aws_iam_policy_document.auditoria_trust: Read complete after 0s [id=2705921516]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create
 <= read (data resources)

Terraform will perform the following actions:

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

  # module.identity.aws_iam_policy.procesamiento_s3 will be created
  + resource "aws_iam_policy" "procesamiento_s3" {
      + arn              = (known after apply)
      + attachment_count = (known after apply)
      + description      = "M├¡nimo privilegio: lectura/escritura sobre un ├║nico prefijo del data lake"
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
      + assume_role_policy    = jsonencode(
            {
              + Statement = [
                  + {
                      + Action    = "sts:AssumeRole"
                      + Effect    = "Allow"
                      + Principal = {
                          + AWS = "arn:aws:iam::000000000000:root"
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
      + policy_arn = "arn:aws:iam::aws:policy/SecurityAudit"
      + role       = "pulso-dev-rol-auditoria"
    }

  # module.identity.aws_iam_role_policy_attachment.procesamiento_s3 will be created
  + resource "aws_iam_role_policy_attachment" "procesamiento_s3" {
      + id         = (known after apply)
      + policy_arn = (known after apply)
      + role       = "pulso-dev-rol-procesamiento"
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

Plan: 23 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + auditoria_role_arn     = (known after apply)
  + bucket_arns            = {
      + bronze = (known after apply)
      + gold   = (known after apply)
      + silver = (known after apply)
    }
  + private_subnet_ids     = {
      + us-east-1a = (known after apply)
      + us-east-1b = (known after apply)
    }
  + procesamiento_role_arn = (known after apply)
  + s3_endpoint_id         = (known after apply)
  + vpc_id                 = (known after apply)
module.identity.aws_iam_role.procesamiento: Creating...
module.network.aws_vpc.this: Creating...
module.identity.aws_iam_role.auditoria: Creating...
module.data_lake.aws_s3_bucket.data_lake["bronze"]: Creating...
module.data_lake.aws_s3_bucket.data_lake["gold"]: Creating...
module.data_lake.aws_s3_bucket.data_lake["silver"]: Creating...
module.identity.aws_iam_role.auditoria: Creation complete after 1s [id=pulso-dev-rol-auditoria]
module.identity.aws_iam_role_policy_attachment.auditoria: Creating...
module.identity.aws_iam_role.procesamiento: Creation complete after 1s [id=pulso-dev-rol-procesamiento]
module.identity.aws_iam_role_policy_attachment.auditoria: Creation complete after 0s [id=pulso-dev-rol-auditoria/arn:aws:iam::aws:policy/SecurityAudit]
module.network.aws_vpc.this: Creation complete after 1s [id=vpc-d6c0461c0b435275d]
module.network.aws_route_table.private: Creating...
module.network.aws_subnet.private["us-east-1b"]: Creating...
module.network.aws_subnet.private["us-east-1a"]: Creating...
module.network.aws_subnet.private["us-east-1b"]: Creation complete after 0s [id=subnet-714b138c928afa498]
module.network.aws_subnet.private["us-east-1a"]: Creation complete after 0s [id=subnet-8fa535c18a96359ba]
module.data_lake.aws_s3_bucket.data_lake["bronze"]: Creation complete after 1s [id=pulso-dev-bronze]
module.data_lake.aws_s3_bucket.data_lake["gold"]: Creation complete after 1s [id=pulso-dev-gold]
module.data_lake.aws_s3_bucket.data_lake["silver"]: Creation complete after 1s [id=pulso-dev-silver]
module.identity.data.aws_iam_policy_document.procesamiento_s3: Reading...
module.data_lake.aws_s3_bucket_public_access_block.security["bronze"]: Creating...
module.data_lake.aws_s3_bucket_public_access_block.security["silver"]: Creating...
module.data_lake.aws_s3_bucket_versioning.versioning["silver"]: Creating...
module.data_lake.aws_s3_bucket_versioning.versioning["bronze"]: Creating...
module.data_lake.aws_s3_bucket_public_access_block.security["gold"]: Creating...
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["silver"]: Creating...
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["gold"]: Creating...
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["bronze"]: Creating...
module.identity.data.aws_iam_policy_document.procesamiento_s3: Read complete after 0s [id=3601482500]
module.identity.aws_iam_policy.procesamiento_s3: Creating...
module.data_lake.aws_s3_bucket_public_access_block.security["gold"]: Creation complete after 0s [id=pulso-dev-gold]
module.identity.aws_iam_policy.procesamiento_s3: Creation complete after 0s [id=arn:aws:iam::000000000000:policy/pulso-dev-procesamiento-s3]
module.identity.aws_iam_role_policy_attachment.procesamiento_s3: Creating...
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["gold"]: Creation complete after 0s [id=pulso-dev-gold]
module.data_lake.aws_s3_bucket_public_access_block.security["bronze"]: Creation complete after 0s [id=pulso-dev-bronze]
module.data_lake.aws_s3_bucket_public_access_block.security["silver"]: Creation complete after 0s [id=pulso-dev-silver]
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["bronze"]: Creation complete after 0s [id=pulso-dev-bronze]
module.data_lake.aws_s3_bucket_server_side_encryption_configuration.sse["silver"]: Creation complete after 0s [id=pulso-dev-silver]
module.network.aws_route_table.private: Creation complete after 0s [id=rtb-cf105a0f65b6baa51]
module.identity.aws_iam_role_policy_attachment.procesamiento_s3: Creation complete after 0s [id=pulso-dev-rol-procesamiento/arn:aws:iam::000000000000:policy/pulso-dev-procesamiento-s3]
module.network.aws_route_table_association.private["us-east-1a"]: Creating...
module.network.aws_route_table_association.private["us-east-1b"]: Creating...
module.network.aws_vpc_endpoint.s3: Creating...
module.network.aws_route_table_association.private["us-east-1a"]: Creation complete after 0s [id=rtbassoc-32dadd0b02b0ef0bd]
module.network.aws_route_table_association.private["us-east-1b"]: Creation complete after 0s [id=rtbassoc-e2c1cb0fd53e04d37]
module.data_lake.aws_s3_bucket_versioning.versioning["bronze"]: Creation complete after 1s [id=pulso-dev-bronze]
module.data_lake.aws_s3_bucket_versioning.versioning["silver"]: Creation complete after 1s [id=pulso-dev-silver]
module.network.aws_vpc_endpoint.s3: Creation complete after 5s [id=vpce-ce9882bb24af7a3c9]

Apply complete! Resources: 23 added, 0 changed, 0 destroyed.

Outputs:

auditoria_role_arn = "arn:aws:iam::000000000000:role/pulso-dev-rol-auditoria"
bucket_arns = {
  "bronze" = "arn:aws:s3:::pulso-dev-bronze"
  "gold" = "arn:aws:s3:::pulso-dev-gold"
  "silver" = "arn:aws:s3:::pulso-dev-silver"
}
private_subnet_ids = {
  "us-east-1a" = "subnet-8fa535c18a96359ba"
  "us-east-1b" = "subnet-714b138c928afa498"
}
procesamiento_role_arn = "arn:aws:iam::000000000000:role/pulso-dev-rol-procesamiento"
s3_endpoint_id = "vpce-ce9882bb24af7a3c9"
vpc_id = "vpc-d6c0461c0b435275d"
```

## 3. aws ec2 describe-vpc-endpoints
```json
{
    "VpcEndpoints": [
        {
            "VpcEndpointId": "vpce-9e5103766239e5bd8",
            "VpcEndpointType": "Gateway",
            "VpcId": "vpc-a90d83640bd6a6b53",
            "ServiceName": "com.amazonaws.us-east-1.s3",
            "State": "deleted",
            "PolicyDocument": "{\"Statement\": [{\"Effect\": \"Allow\", \"Principal\": \"*\", \"Action\": \"*\", \"Resource\": \"*\"}]}",
            "RouteTableIds": [
                "rtb-30932815db3038192"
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
            "CreationTimestamp": "2026-12-04T15:03:17+00:00",
            "Tags": [
                {
                    "Key": "Name",
                    "Value": "pulso-dev-vpce-s3"
                },
                {
                    "Key": "CostCenter",
                    "Value": "CC-1042"
                },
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
                }
            ],
            "OwnerId": "000000000000"
        },
        {
            "VpcEndpointId": "vpce-ce9882bb24af7a3c9",
            "VpcEndpointType": "Gateway",
            "VpcId": "vpc-d6c0461c0b435275d",
            "ServiceName": "com.amazonaws.us-east-1.s3",
            "State": "available",
            "PolicyDocument": "{\"Statement\": [{\"Effect\": \"Allow\", \"Principal\": \"*\", \"Action\": \"*\", \"Resource\": \"*\"}]}",
            "RouteTableIds": [
                "rtb-cf105a0f65b6baa51"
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
            "CreationTimestamp": "2026-12-04T15:37:04+00:00",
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
                    "Key": "Name",
                    "Value": "pulso-dev-vpce-s3"
                },
                {
                    "Key": "Project",
                    "Value": "pulso-plataforma-datos"
                },
                {
                    "Key": "CostCenter",
                    "Value": "CC-1042"
                }
            ],
            "OwnerId": "000000000000"
        }
    ]
}
```
