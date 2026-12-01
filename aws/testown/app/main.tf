data "aws_s3_bucket" "site_bucket" {
  bucket = "hello-world-site-gowri-20261201"
}

resource "aws_s3_object" "index_page" {
  bucket       = data.aws_s3_bucket.site_bucket.id
  key          = "index.html"
  content      = "<h1>Hello World</h1>"
  content_type = "text/html"

  tags = {
    Name  = "index.html"
    Stack = "app"
  }
}