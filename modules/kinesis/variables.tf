variable "name_prefix" {
  description = "Prefijo de nombres con el entorno (ej. pulso-dev). Se usa para nombrar stream, Firehose, rol y alarmas."
  type        = string
}

variable "shard_count" {
  description = "Cantidad de shards del stream (modo PROVISIONED). Cada shard admite 1 MB/s de entrada: para 2 MB/s hacen falta al menos 2."
  type        = number
  default     = 2

  validation {
    condition     = var.shard_count >= 2
    error_message = "shard_count debe ser al menos 2."
  }
}

variable "retention_hours" {
  description = "Horas de retencion de los registros en el stream (24 a 8760)."
  type        = number
  default     = 24
}

variable "data_bucket_arn" {
  description = "ARN del bucket S3 (capa bronze) donde Firehose persiste los datos crudos."
  type        = string
}

variable "data_prefix" {
  description = "Prefijo base en S3 para los datos entregados por Firehose. Debe terminar en '/'."
  type        = string
  default     = "ingesta/"

  validation {
    condition     = endswith(var.data_prefix, "/")
    error_message = "data_prefix debe terminar en '/'."
  }
}

variable "error_prefix" {
  description = "Prefijo en S3 para registros que Firehose no pudo entregar. Debe terminar en '/'."
  type        = string
  default     = "ingesta-errores/"

  validation {
    condition     = endswith(var.error_prefix, "/")
    error_message = "error_prefix debe terminar en '/'."
  }
}

variable "buffering_size" {
  description = "Tamano del buffer de Firehose en MB antes de escribir en S3. En desarrollo: 5."
  type        = number
  default     = 5

  validation {
    condition     = var.buffering_size >= 1 && var.buffering_size <= 128
    error_message = "buffering_size debe estar entre 1 y 128 MB."
  }
}

variable "buffering_interval" {
  description = "Segundos que Firehose espera antes de escribir en S3 aunque el buffer no se llene. En desarrollo: 60."
  type        = number
  default     = 60

  validation {
    condition     = var.buffering_interval >= 0 && var.buffering_interval <= 900
    error_message = "buffering_interval debe estar entre 0 y 900 segundos."
  }
}

variable "log_retention_days" {
  description = "Dias de retencion de los logs de entrega de Firehose en CloudWatch."
  type        = number
  default     = 7
}

variable "alarm_actions" {
  description = "ARNs (ej. topics SNS) a notificar cuando una alarma pase a ALARM. Vacio = sin notificacion."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags adicionales para los recursos del modulo."
  type        = map(string)
  default     = {}
}

variable "create_alarm_topic" {
  description = "Crea un topic SNS al que notifican todas las alarmas del módulo."
  type        = bool
  default     = true
}

variable "incoming_bytes_alarm_ratio" {
  description = "Fracción de la capacidad de escritura del stream a partir de la cual avisa la alarma de IncomingBytes (0.8 = 80%)."
  type        = number
  default     = 0.8

  validation {
    condition     = var.incoming_bytes_alarm_ratio > 0 && var.incoming_bytes_alarm_ratio <= 1
    error_message = "incoming_bytes_alarm_ratio debe estar entre 0 y 1."
  }
}

variable "iterator_age_threshold_ms" {
  description = "Milisegundos de atraso de los consumidores a partir de los cuales salta la alarma de iterator age."
  type        = number
  default     = 60000
}

variable "data_freshness_threshold_seconds" {
  description = "Segundos que pueden tardar los datos en llegar a S3 antes de que salte la alarma de frescura de Firehose."
  type        = number
  default     = 300
}