resource "aws_s3_bucket" "site" {
  bucket = "cta-sprint4-${replace(var.domain_name, ".", "-")}"
}

# S3公開を全部ブロック（CloudFront経由のみ）
resource "aws_s3_bucket_public_access_block" "site" {
  bucket                  = aws_s3_bucket.site.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 静的ファイル配置
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.site.id
  key          = "index.html"
  source       = "${path.module}/index.html"
  content_type = "text/html"
  etag         = filemd5("${path.module}/index.html")
}

resource "aws_s3_object" "css" {
  bucket       = aws_s3_bucket.site.id
  key          = "style.css"
  source       = "${path.module}/style.css"
  content_type = "text/css"
  etag         = filemd5("${path.module}/style.css")
}
