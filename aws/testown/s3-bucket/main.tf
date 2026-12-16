resource "aws_s3_bucket" "testing_b001" {
  bucket        = "testing-b001"
  force_destroy = true

  tags = {
    Name = "testing-b001"
  }
}

resource "aws_s3_bucket_public_access_block" "testing_b001_public_access_block" {
  bucket = aws_s3_bucket.testing_b001.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "testing_b001_sse" {
  bucket = aws_s3_bucket.testing_b001.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket" "cost_testbucket14" {
  bucket        = "cost-testbucket14"
  force_destroy = true

  tags = {
    Name  = "cost-testbucket14"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "cost_testbucket14_public_access_block" {
  bucket = aws_s3_bucket.cost_testbucket14.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cost_testbucket14_sse" {
  bucket = aws_s3_bucket.cost_testbucket14.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket" "test_bucket" {
  bucket = "test-bucket-gowri-20261201"

  tags = {
    Name = "test-bucket-gowri-20261201"
  }
}

resource "aws_s3_bucket_public_access_block" "test_bucket_public_access_block" {
  bucket = aws_s3_bucket.test_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "bucket_gowri_test202612" {
  bucket = "bucket-gowri-test202612"

  tags = {
    Name = "bucket-gowri-test202612"
  }
}

resource "aws_s3_bucket_public_access_block" "bucket_gowri_test202612_public_access_block" {
  bucket = aws_s3_bucket.bucket_gowri_test202612.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "testbucket_cost001" {
  bucket = "testbucket-cost001"

  tags = {
    Name  = "testbucket-cost001"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "testbucket_cost001_public_access_block" {
  bucket = aws_s3_bucket.testbucket_cost001.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "testbucket_cost001_sse" {
  bucket = aws_s3_bucket.testbucket_cost001.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket" "testing_bk345" {
  bucket        = "testing-bk345"
  force_destroy = true

  tags = {
    Name = "testing-bk345"
  }
}

resource "aws_s3_bucket_public_access_block" "testing_bk345_public_access_block" {
  bucket = aws_s3_bucket.testing_bk345.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "testing_bk345_sse" {
  bucket = aws_s3_bucket.testing_bk345.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}