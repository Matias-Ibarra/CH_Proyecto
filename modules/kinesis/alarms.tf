# Alarmas de observabilidad de ingesta.
# Nota: LocalStack no genera estas metricas, asi que en LocalStack las alarmas
# quedan en INSUFFICIENT_DATA. En AWS real se activarian con trafico real.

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
  alarm_actions       = var.alarm_actions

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
  alarm_actions       = var.alarm_actions

  dimensions = {
    StreamName = aws_kinesis_stream.this.name
  }

  tags = var.tags
}
