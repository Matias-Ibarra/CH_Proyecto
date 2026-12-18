# Rol que asume Firehose para leer del stream, escribir en S3 y registrar logs.

data "aws_iam_policy_document" "firehose_assume" {
  statement {
    sid     = "FirehoseAssumeRole"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["firehose.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "firehose" {
  # 1) Leer del Kinesis Data Stream
  statement {
    sid    = "ReadFromKinesisStream"
    effect = "Allow"
    actions = [
      "kinesis:DescribeStream",
      "kinesis:DescribeStreamSummary",
      "kinesis:GetShardIterator",
      "kinesis:GetRecords",
      "kinesis:ListShards",
    ]
    resources = [aws_kinesis_stream.this.arn]
  }

  # 2) Descifrar el stream (cifrado con KMS)
  statement {
    sid       = "DecryptStreamWithKms"
    effect    = "Allow"
    actions   = ["kms:Decrypt"]
    resources = [aws_kms_key.stream.arn]
  }

  # 3) Escribir en el bucket del Data Lake, solo bajo los prefijos de ingesta
  statement {
    sid    = "S3BucketLevel"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:ListBucket",
      "s3:ListBucketMultipartUploads",
    ]
    resources = [var.data_bucket_arn]
  }

  statement {
    sid    = "S3ObjectsUnderIngestaPrefixes"
    effect = "Allow"
    actions = [
      "s3:AbortMultipartUpload",
      "s3:GetObject",
      "s3:PutObject",
    ]
    resources = [
      "${var.data_bucket_arn}/${var.data_prefix}*",
      "${var.data_bucket_arn}/${var.error_prefix}*",
    ]
  }

  # 4) Escribir logs en CloudWatch, solo en su propio log group
  statement {
    sid       = "WriteDeliveryLogs"
    effect    = "Allow"
    actions   = ["logs:PutLogEvents"]
    resources = ["${aws_cloudwatch_log_group.firehose.arn}:log-stream:*"]
  }
}

resource "aws_iam_role" "firehose" {
  name               = "${var.name_prefix}-rol-firehose"
  description        = "Rol de Firehose: lee del stream de ingesta y escribe en S3 bronze."
  assume_role_policy = data.aws_iam_policy_document.firehose_assume.json

  tags = var.tags
}

resource "aws_iam_role_policy" "firehose" {
  name   = "${var.name_prefix}-firehose-ingesta"
  role   = aws_iam_role.firehose.id
  policy = data.aws_iam_policy_document.firehose.json
}
