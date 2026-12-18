output "vpc_id" { value = module.network.vpc_id }
output "private_subnet_ids" { value = module.network.private_subnet_ids }
output "s3_endpoint_id" { value = module.network.s3_endpoint_id }
output "bucket_arns" { value = module.data_lake.bucket_arns }
output "procesamiento_role_arn" { value = module.identity.procesamiento_role_arn }
output "auditoria_role_arn" { value = module.identity.auditoria_role_arn }
output "kinesis_stream_name" {
  description = "Nombre del stream de ingesta (lo usan los productores)."
  value       = module.kinesis.stream_name
}

output "firehose_name" {
  description = "Nombre del delivery stream de Firehose."
  value       = module.kinesis.firehose_name
}

output "firehose_role_arn" {
  description = "ARN del rol de Firehose."
  value       = module.kinesis.firehose_role_arn
}

output "alarm_topic_arn" {
  description = "Topic SNS de las alarmas de ingesta."
  value       = module.kinesis.alarm_topic_arn
}