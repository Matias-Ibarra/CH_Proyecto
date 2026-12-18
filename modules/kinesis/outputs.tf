output "stream_name" {
  description = "Nombre del Kinesis Data Stream (lo usan los productores)."
  value       = aws_kinesis_stream.this.name
}

output "stream_arn" {
  description = "ARN del Kinesis Data Stream."
  value       = aws_kinesis_stream.this.arn
}

output "firehose_name" {
  description = "Nombre del delivery stream de Firehose."
  value       = aws_kinesis_firehose_delivery_stream.bronze.name
}

output "firehose_arn" {
  description = "ARN del delivery stream de Firehose."
  value       = aws_kinesis_firehose_delivery_stream.bronze.arn
}

output "firehose_role_arn" {
  description = "ARN del rol que asume Firehose."
  value       = aws_iam_role.firehose.arn
}

output "kms_key_arn" {
  description = "ARN de la clave KMS que cifra el stream."
  value       = aws_kms_key.stream.arn
}

output "alarm_names" {
  description = "Nombres de las alarmas de CloudWatch del módulo."
  value = [
    aws_cloudwatch_metric_alarm.write_throughput_exceeded.alarm_name,
    aws_cloudwatch_metric_alarm.read_throughput_exceeded.alarm_name,
    aws_cloudwatch_metric_alarm.incoming_bytes_near_limit.alarm_name,
    aws_cloudwatch_metric_alarm.iterator_age.alarm_name,
    aws_cloudwatch_metric_alarm.firehose_data_freshness.alarm_name,
    aws_cloudwatch_metric_alarm.firehose_delivery_failures.alarm_name,
  ]
}

output "alarm_topic_arn" {
  description = "ARN del topic SNS de alarmas (null si no se crea)."
  value       = one(aws_sns_topic.alarms[*].arn)
}
