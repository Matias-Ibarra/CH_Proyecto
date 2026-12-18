# Alarmas de observabilidad de ingesta.
# Nota: LocalStack no genera estas metricas, asi que en LocalStack las alarmas
# quedan en INSUFFICIENT_DATA. En AWS real se activarian con trafico real.

locals {
  # Capacidad de escritura del stream en bytes por periodo de 60 s:
  # shards x 1 MB/s x 60 s
  incoming_bytes_capacity = var.shard_count * 1048576 * 60

  # Acciones de todas las alarmas: las indicadas por variable + el topic SNS propio (si se crea)
  alarm_actions = concat(var.alarm_actions, aws_sns_topic.alarms[*].arn)
}

# ---------- Notificaciones ----------
resource "aws_sns_topic" "alarms" {
  count = var.create_alarm_topic ? 1 : 0

  name = "${local.stream_name}-alarmas"
  tags = var.tags
}

# ---------- Limites ya superados (ProvisionedThroughputExceeded) ----------
resource "aws_cloudwatch_metric_alarm" "write_throughput_exceeded" {
  alarm_name          = "${local.stream_name}-write-throughput-exceeded"
  alarm_description   = "Hay escrituras rechazadas por superar el throughput provisionado (1 MB/s o 1000 registros/s por shard). Suele indicar hot shard o falta de shards."
  namespace           = "AWS/Kinesis"
  metric_name         = "WriteProvisionedThroughputExceeded"
  statistic           = "Sum"
  period              = 60
  evaluation_periods  = 1
  threshold           = 0
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = local.alarm_actions

  dimensions = {
    StreamName = aws_kinesis_stream.this.name
  }

  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "read_throughput_exceeded" {
  alarm_name          = "${local.stream_name}-read-throughput-exceeded"
  alarm_description   = "Los consumidores superan el limite de lectura del shard (2 MB/s o 5 lecturas/s por shard)."
  namespace           = "AWS/Kinesis"
  metric_name         = "ReadProvisionedThroughputExceeded"
  statistic           = "Sum"
  period              = 60
  evaluation_periods  = 1
  threshold           = 0
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = local.alarm_actions

  dimensions = {
    StreamName = aws_kinesis_stream.this.name
  }

  tags = var.tags
}

# ---------- Avisos ANTES de llegar al limite ----------
resource "aws_cloudwatch_metric_alarm" "incoming_bytes_near_limit" {
  alarm_name          = "${local.stream_name}-incoming-bytes-near-limit"
  alarm_description   = "La entrada sostenida supera el ${var.incoming_bytes_alarm_ratio * 100}% de la capacidad del stream (${var.shard_count} shard(s) x 1 MB/s). Conviene agregar shards antes de empezar a rechazar escrituras."
  namespace           = "AWS/Kinesis"
  metric_name         = "IncomingBytes"
  statistic           = "Sum"
  period              = 60
  evaluation_periods  = 3
  datapoints_to_alarm = 3
  threshold           = local.incoming_bytes_capacity * var.incoming_bytes_alarm_ratio
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = local.alarm_actions

  dimensions = {
    StreamName = aws_kinesis_stream.this.name
  }

  tags = var.tags
}

# ---------- Consumo: los consumidores (Firehose, Lambda, Flink) se estan atrasando ----------
resource "aws_cloudwatch_metric_alarm" "iterator_age" {
  alarm_name          = "${local.stream_name}-iterator-age"
  alarm_description   = "Los consumidores van atrasados: el registro mas viejo sin leer supera ${var.iterator_age_threshold_ms} ms. Riesgo de perder datos si supera la retencion del stream."
  namespace           = "AWS/Kinesis"
  metric_name         = "GetRecords.IteratorAgeMilliseconds"
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 3
  datapoints_to_alarm = 3
  threshold           = var.iterator_age_threshold_ms
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = local.alarm_actions

  dimensions = {
    StreamName = aws_kinesis_stream.this.name
  }

  tags = var.tags
}

# ---------- Entrega de Firehose a S3 ----------
resource "aws_cloudwatch_metric_alarm" "firehose_data_freshness" {
  alarm_name          = "${local.firehose_name}-data-freshness"
  alarm_description   = "Los datos tardan mas de ${var.data_freshness_threshold_seconds} s en llegar a S3 (el buffer configurado es de ${var.buffering_interval} s)."
  namespace           = "AWS/Firehose"
  metric_name         = "DeliveryToS3.DataFreshness"
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 3
  datapoints_to_alarm = 3
  threshold           = var.data_freshness_threshold_seconds
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = local.alarm_actions

  dimensions = {
    DeliveryStreamName = aws_kinesis_firehose_delivery_stream.bronze.name
  }

  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "firehose_delivery_failures" {
  alarm_name          = "${local.firehose_name}-delivery-failures"
  alarm_description   = "Firehose esta fallando al entregar datos a S3 (tasa de exito por debajo de 100%). Revisar el log group y el prefijo de errores."
  namespace           = "AWS/Firehose"
  metric_name         = "DeliveryToS3.Success"
  statistic           = "Average"
  period              = 300
  evaluation_periods  = 1
  threshold           = 1
  comparison_operator = "LessThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = local.alarm_actions

  dimensions = {
    DeliveryStreamName = aws_kinesis_firehose_delivery_stream.bronze.name
  }

  tags = var.tags
}