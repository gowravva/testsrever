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