resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = merge(var.tags, { Name = "${var.name_prefix}-vpc-datos" })
}

# Subredes privadas: map_public_ip_on_launch = false y SIN ruta a un Internet Gateway.
resource "aws_subnet" "private" {
  for_each                = var.private_subnets
  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.key
  cidr_block              = each.value
  map_public_ip_on_launch = false
  tags                    = merge(var.tags, { Name = "${var.name_prefix}-priv-${each.key}", Tier = "private" })
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id
  tags   = merge(var.tags, { Name = "${var.name_prefix}-rt-privada" })
  # Sin bloque route 0.0.0.0/0: estas subredes no salen a internet.
}

resource "aws_route_table_association" "private" {
  for_each       = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}

# Política del Gateway Endpoint: solo los buckets del proyecto.
# El Principal "*" es obligatorio en las políticas de endpoint; lo que se
# restringe es el recurso. Todo lo que no figure aquí queda denegado.
data "aws_iam_policy_document" "s3_endpoint" {
  statement {
    sid    = "NivelBucketSoloProyecto"
    effect = "Allow"
    actions = [
      "s3:ListBucket",
      "s3:GetBucketLocation",
      "s3:ListBucketMultipartUploads",
    ]
    resources = var.allowed_bucket_arns

    principals {
      type        = "*"
      identifiers = ["*"]
    }
  }

  statement {
    sid    = "NivelObjetoSoloProyecto"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:AbortMultipartUpload",
    ]
    resources = [for arn in var.allowed_bucket_arns : "${arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
  }
}

# Gateway Endpoint para S3: sin costo por hora ni por GB, agrega una ruta
# (prefix list de S3) a las tablas de ruteo indicadas.
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.this.id
  service_name      = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.private.id]
  policy            = data.aws_iam_policy_document.s3_endpoint.json
  tags              = merge(var.tags, { Name = "${var.name_prefix}-vpce-s3" })
}
