locals {
  stream_name   = "${var.name_prefix}-ingesta"
  firehose_name = "${var.name_prefix}-ingesta-bronze"

  # Dimension de shards: para un throughput de entrada hipotetico de 2 MB/s
  # y 1 MB/s por shard -> ceil(2 / 1) = 2 shards como minimo.
}

# ---------- Cifrado (KMS) ----------
resource "aws_kms_key" "stream" {
  description             = "Clave KMS para cifrar el stream ${local.stream_name}"
  enable_key_rotation     = true
  deletion_window_in_days = 7

  tags = var.tags
}

resource "aws_kms_alias" "stream" {
  name          = "alias/${local.stream_name}"
  target_key_id = aws_kms_key.stream.key_id
}

# ---------- Kinesis Data Stream (modo PROVISIONED) ----------
resource "aws_kinesis_stream" "this" {
  name             = local.stream_name
  shard_count      = var.shard_count
  retention_period = var.retention_hours

  stream_mode_details {
    stream_mode = "PROVISIONED"
  }

  encryption_type = "KMS"
  kms_key_id      = aws_kms_key.stream.arn

  # Metricas por shard: necesarias para ver Read/WriteProvisionedThroughputExceeded
  shard_level_metrics = [
    "IncomingBytes",
    "IncomingRecords",
    "OutgoingBytes",
    "OutgoingRecords",
    "ReadProvisionedThroughputExceeded",
    "WriteProvisionedThroughputExceeded",
  ]

  tags = merge(var.tags, { Name = local.stream_name })
}

# ---------- Logs de entrega de Firehose ----------
resource "aws_cloudwatch_log_group" "firehose" {
  name              = "/aws/kinesisfirehose/${local.firehose_name}"
  retention_in_days = var.log_retention_days

  tags = var.tags
}

resource "aws_cloudwatch_log_stream" "firehose_s3" {
  name           = "S3Delivery"
  log_group_name = aws_cloudwatch_log_group.firehose.name
}

# ---------- Kinesis Data Firehose: Kinesis -> S3 (bronze) ----------
resource "aws_kinesis_firehose_delivery_stream" "bronze" {
  name = local.firehose_name

  # "extended_s3" es el destino S3 con prefijos dinamicos, buffering y logging.
  destination = "extended_s3"

  kinesis_source_configuration {
    kinesis_stream_arn = aws_kinesis_stream.this.arn
    role_arn           = aws_iam_role.firehose.arn
  }

  extended_s3_configuration {
    role_arn   = aws_iam_role.firehose.arn
    bucket_arn = var.data_bucket_arn

    prefix              = "${var.data_prefix}year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/"
    error_output_prefix = "${var.error_prefix}!{firehose:error-output-type}/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/"

    # Buffering agresivo para desarrollo: feedback rapido en S3
    buffering_size     = var.buffering_size
    buffering_interval = var.buffering_interval

    cloudwatch_logging_options {
      enabled         = true
      log_group_name  = aws_cloudwatch_log_group.firehose.name
      log_stream_name = aws_cloudwatch_log_stream.firehose_s3.name
    }
  }

  tags = merge(var.tags, { Name = local.firehose_name })

  # El rol necesita sus permisos antes de crear el delivery stream
  depends_on = [aws_iam_role_policy.firehose]
}
