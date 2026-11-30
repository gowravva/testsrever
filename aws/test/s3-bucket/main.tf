resource "aws_s3_bucket" "teststaging_bucket1" {
  bucket        = "teststaging-bucket1"
  force_destroy = true

  tags = {
    Name  = "teststaging-bucket1"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "teststaging_bucket1_public_access_block" {
  bucket = aws_s3_bucket.teststaging_bucket1.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "teststaging_bucket1_sse" {
  bucket = aws_s3_bucket.teststaging_bucket1.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket" "stagingtest1_bk00" {
  bucket        = "stagingtest1-bk00"
  force_destroy = true

  tags = {
    Name  = "stagingtest1-bk00"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "stagingtest1_bk00_public_access_block" {
  bucket = aws_s3_bucket.stagingtest1_bk00.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "stagingtest1_bk00_sse" {
  bucket = aws_s3_bucket.stagingtest1_bk00.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}