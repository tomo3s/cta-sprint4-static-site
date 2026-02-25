output "site_url" {
  value = "https://${local.fqdn}/"
}

output "route53_nameservers" {
  value = aws_route53_zone.this.name_servers
}

output "s3_bucket_name" {
  value = aws_s3_bucket.site.bucket
}

output "cloudfront_domain" {
  value = aws_cloudfront_distribution.cdn.domain_name
}
