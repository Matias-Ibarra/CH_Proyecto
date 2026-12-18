data "aws_caller_identity" "current" {}

# ---------- Rol de EJECUCIÓN (identidad de máquina) ----------
data "aws_iam_policy_document" "procesamiento_trust" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type = "Service"
      # Lambda hoy; Managed Service for Apache Flink (Clase 4) más adelante.
      identifiers = ["lambda.amazonaws.com", "kinesisanalytics.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "procesamiento" {
  name               = "${var.name_prefix}-rol-procesamiento"
  assume_role_policy = data.aws_iam_policy_document.procesamiento_trust.json
  tags               = var.tags
}

data "aws_iam_policy_document" "procesamiento_s3" {
  # ListBucket se evalúa sobre el BUCKET (no sobre objetos) y se acota con s3:prefix.
  statement {
    sid       = "ListarSoloPrefijo"
    actions   = ["s3:ListBucket"]
    resources = [var.data_bucket_arn]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values   = ["${var.allowed_prefix}*"]
    }
  }
  # GetObject / PutObject se evalúan sobre OBJETOS: bucket/prefijo/*
  statement {
    sid       = "LeerEscribirPrefijo"
    actions   = ["s3:GetObject", "s3:PutObject"]
    resources = ["${var.data_bucket_arn}/${var.allowed_prefix}*"]
  }
}

resource "aws_iam_policy" "procesamiento_s3" {
  name        = "${var.name_prefix}-procesamiento-s3"
  description = "Mínimo privilegio: lectura/escritura sobre un único prefijo del data lake"
  policy      = data.aws_iam_policy_document.procesamiento_s3.json
}

resource "aws_iam_role_policy_attachment" "procesamiento_s3" {
  role       = aws_iam_role.procesamiento.name
  policy_arn = aws_iam_policy.procesamiento_s3.arn
}

# ---------- Rol de AUDITORÍA (identidad humana, solo lectura) ----------
# La trust policy nombra principals concretos (no la cuenta completa).
# En AWS real se recomienda añadir además una condición de MFA:
#   condition { test = "Bool" variable = "aws:MultiFactorAuthPresent" values = ["true"] }
data "aws_iam_policy_document" "auditoria_trust" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "AWS"
      identifiers = var.audit_trusted_principal_arns
    }
  }
}

resource "aws_iam_role" "auditoria" {
  name                 = "${var.name_prefix}-rol-auditoria"
  description          = "Solo lectura para auditoría del plano de control."
  assume_role_policy   = data.aws_iam_policy_document.auditoria_trust.json
  max_session_duration = 3600
  tags                 = var.tags
}

# Reemplaza a la managed SecurityAudit (Resource "*" en casi todo) por una
# policy de solo lectura acotada a los recursos del proyecto.
data "aws_iam_policy_document" "auditoria_lectura" {
  statement {
    sid    = "LeerConfigBucketsDelProyecto"
    effect = "Allow"
    actions = [
      "s3:ListBucket",
      "s3:GetBucketLocation",
      "s3:GetBucketPolicy",
      "s3:GetBucketVersioning",
      "s3:GetEncryptionConfiguration",
      "s3:GetBucketPublicAccessBlock",
    ]
    resources = var.audit_bucket_arns
  }

  statement {
    sid    = "DescribirRed"
    effect = "Allow"
    actions = [
      "ec2:DescribeVpcs",
      "ec2:DescribeSubnets",
      "ec2:DescribeRouteTables",
      "ec2:DescribeVpcEndpoints",
      "ec2:DescribeInternetGateways",
    ]
    # Las acciones Describe de EC2 no admiten restricción por recurso.
    resources = ["*"]
  }

  statement {
    sid    = "LeerRolesDelProyecto"
    effect = "Allow"
    actions = [
      "iam:GetRole",
      "iam:GetRolePolicy",
      "iam:ListRolePolicies",
      "iam:ListAttachedRolePolicies",
    ]
    resources = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.name_prefix}-*"]
  }

  statement {
    sid    = "LeerPoliticasDelProyecto"
    effect = "Allow"
    actions = [
      "iam:GetPolicy",
      "iam:GetPolicyVersion",
      "iam:ListPolicyVersions",
    ]
    resources = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/${var.name_prefix}-*"]
  }
}

resource "aws_iam_policy" "auditoria_lectura" {
  name        = "${var.name_prefix}-auditoria-lectura"
  description = "Solo lectura: configuración de buckets, red y roles del proyecto."
  policy      = data.aws_iam_policy_document.auditoria_lectura.json
}

resource "aws_iam_role_policy_attachment" "auditoria" {
  role       = aws_iam_role.auditoria.name
  policy_arn = aws_iam_policy.auditoria_lectura.arn
}