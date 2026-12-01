resource "aws_cloudfront_origin_access_control" "site_oac" {
  name                              = "hello-world-site-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

output "site_oac_id" {
  value = aws_cloudfront_origin_access_control.site_oac.id
}

output "site_oac_arn" {
  value = aws_cloudfront_origin_access_control.site_oac.arn
}