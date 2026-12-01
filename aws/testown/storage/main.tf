data "aws_cloudfront_origin_access_control" "site_oac" {
  # TODO: replace with the id of the deployed "hello-world-site-oac" (output of the cdn stack).
  # The data source supports lookup by id only; the id is not visible in the deployed config.
  id = "REPLACE_WITH_OAC_ID"
}

data "aws_cloudfront_cache_policy" "caching_optimized" {
  name = "Managed-CachingOptimized"
}

resource "aws_s3_bucket" "site_bucket" {
  bucket        = "hello-world-site-gowri-20261201"
  force_destroy = true

  tags = {
    Name  = "hello-world-site-gowri-20261201"
    Stack = "storage"
  }
}

resource "aws_s3_bucket_public_access_block" "site_bucket_public_access_block" {
  bucket = aws_s3_bucket.site_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_cloudfront_distribution" "site_distribution" {
  enabled             = true
  comment             = "hello-world-site-distribution"
  default_root_object = "index.html"

  origin {
    domain_name              = aws_s3_bucket.site_bucket.bucket_regional_domain_name
    origin_id                = "site-bucket-origin"
    origin_access_control_id = data.aws_cloudfront_origin_access_control.site_oac.id
  }

  default_cache_behavior {
    target_origin_id       = "site-bucket-origin"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    viewer_protocol_policy = "redirect-to-https"
    compress               = true
    cache_policy_id        = data.aws_cloudfront_cache_policy.caching_optimized.id
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name  = "hello-world-site-distribution"
    Stack = "storage"
  }
}

resource "aws_s3_bucket_policy" "site_bucket_policy" {
  bucket = aws_s3_bucket.site_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowCloudFrontServicePrincipalReadOnly"
        Effect = "Allow"
        Principal = {
          Service = "cloudfront.amazonaws.com"
        }
        Action   = "s3:GetObject"
        Resource = "${aws_s3_bucket.site_bucket.arn}/*"
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.site_distribution.arn
          }
        }
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.site_bucket_public_access_block]
}

output "site_bucket_id" {
  value = aws_s3_bucket.site_bucket.id
}

output "site_bucket_arn" {
  value = aws_s3_bucket.site_bucket.arn
}

output "site_distribution_id" {
  value = aws_cloudfront_distribution.site_distribution.id
}

output "site_distribution_domain_name" {
  value = aws_cloudfront_distribution.site_distribution.domain_name
}