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

# Note: aws_s3_bucket_public_access_block has no name argument, so the requested
# name "bucket-gowri-test202612-public-access-block" is used only as the resource's
# local label. The block is identified in AWS by the bucket it is attached to.
resource "aws_s3_bucket_public_access_block" "bucket_gowri_test202612_public_access_block" {
  bucket = aws_s3_bucket.bucket_gowri_test202612.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}