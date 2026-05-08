locals {
  lambda_name = "lambda-b-${var.env}"   # e.g. lambda-a-sit, lambda-a-prod
}

# ── IAM role ──────────────────────────────────────────────────────────────────

resource "aws_iam_role" "exec" {
  name = "${local.lambda_name}-exec-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "basic_exec" {
  role       = aws_iam_role.exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# ── Zip source code ───────────────────────────────────────────────────────────

data "archive_file" "zip" {
  type        = "zip"
  source_dir  = var.lambda_src_path        # ← Jenkins passes this in
  output_path = "${path.module}/lambda-a.zip"
}

# ── Lambda function ───────────────────────────────────────────────────────────

resource "aws_lambda_function" "main" {
  function_name    = local.lambda_name
  role             = aws_iam_role.exec.arn
  handler          = "index.handler"
  runtime          = "nodejs20.x"
  filename         = data.archive_file.zip.output_path
  source_code_hash = data.archive_file.zip.output_base64sha256
  memory_size      = var.lambda_memory
  timeout          = var.lambda_timeout

  environment {
    variables = {
      ENV = var.env
    }
  }

  tags = {
    Lambda      = "lambda-b"
    Environment = var.env
    Region      = var.region
    ManagedBy   = "terraform"
  }
}