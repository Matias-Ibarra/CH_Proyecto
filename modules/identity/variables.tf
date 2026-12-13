variable "name_prefix" {
  description = "Prefijo de nombres con el entorno (ej. pulso-dev). Se usa en roles y políticas."
  type        = string
}

variable "data_bucket_arn" {
  description = "ARN del bucket donde escribe el procesamiento"
  type        = string
}

variable "allowed_prefix" {
  description = "Prefijo (sin barra inicial) al que se limita el acceso, p. ej. silver/"
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9_-]+/$", var.allowed_prefix))
    error_message = "allowed_prefix debe terminar en '/' y no empezar con '/', p. ej. silver/."
  }
}

variable "audit_trusted_principal_arns" {
  description = "ARNs de los usuarios o roles concretos que pueden asumir el rol de auditoría."
  type        = list(string)

  validation {
    condition = (
      length(var.audit_trusted_principal_arns) > 0 &&
      alltrue([
        for a in var.audit_trusted_principal_arns :
        can(regex("^arn:aws:iam::[0-9]{12}:(user|role)/.+$", a))
      ])
    )
    error_message = "Indicá al menos un usuario o rol específico (arn:aws:iam::<cuenta>:user/... o role/...). No se permite confiar en la cuenta completa (:root)."
  }
}

variable "audit_bucket_arns" {
  description = "ARNs de los buckets del proyecto cuya configuración puede leer el rol de auditoría."
  type        = list(string)
}

variable "tags" {
  description = "Tags adicionales para los recursos del módulo."
  type        = map(string)
  default     = {}
}
