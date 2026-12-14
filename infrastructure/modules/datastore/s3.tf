# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket

locals {
  main_bucket_name        = "${var.app}-${var.environment}-main"
  static_site_bucket_name = "${var.app}-${var.environment}-static-site"
}

# Main bucket for static storage
resource "aws_s3_bucket" "main_bucket" {
  bucket = local.main_bucket_name

  tags = {
    Name        = local.main_bucket_name
    Environment = var.environment
  }
}

resource "aws_s3_bucket_versioning" "main_bucket" {
  bucket = aws_s3_bucket.main_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "main_bucket" {
  bucket = aws_s3_bucket.main_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Bucket for static site storage
resource "aws_s3_bucket" "static_site_bucket" {
  bucket = local.static_site_bucket_name

  tags = merge(var.tags, {
    Name        = local.static_site_bucket_name
    Environment = var.environment
  })
}

resource "aws_s3_bucket_versioning" "static_site_bucket_versioning" {
  bucket = aws_s3_bucket.static_site_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "static_site_bucket" {
  bucket = aws_s3_bucket.static_site_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}