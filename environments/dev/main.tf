locals {
  name_prefix = "pulso-${var.environment}"
}

module "network" {
  source          = "../../modules/network"
  name_prefix     = local.name_prefix
  vpc_cidr        = var.vpc_cidr
  private_subnets = var.private_subnets
  region          = var.region

  # El Gateway Endpoint solo permite acceder a los buckets del proyecto
  allowed_bucket_arns = values(module.data_lake.bucket_arns)
}

module "data_lake" {
  source        = "../../modules/s3_data_lake"
  name_prefix   = local.name_prefix
  buckets       = var.data_lake_buckets
  force_destroy = var.environment == "dev" # en prod, jamás
}

# Principal concreto que puede asumir el rol de auditoría
# (en un equipo real, aquí iría el ARN de un rol de SSO o de un usuario existente).
resource "aws_iam_user" "auditor" {
  name = "${local.name_prefix}-auditor"
}

# Composición: el output de un módulo es el input del siguiente.
module "identity" {
  source          = "../../modules/identity"
  name_prefix     = local.name_prefix
  data_bucket_arn = module.data_lake.bucket_arns["silver"]
  allowed_prefix  = "eventos/"

  audit_trusted_principal_arns = [aws_iam_user.auditor.arn]
  audit_bucket_arns            = values(module.data_lake.bucket_arns)
}

module "kinesis" {
  source          = "../../modules/kinesis"
  name_prefix     = local.name_prefix
  shard_count     = var.kinesis_shard_count
  data_bucket_arn = module.data_lake.bucket_arns["bronze"]
}