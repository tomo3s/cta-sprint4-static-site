# Hosted Zone（tmr-lab.net）
resource "aws_route53_zone" "this" {
  name = var.domain_name
}

# A (ALIAS) -> CloudFront
resource "aws_route53_record" "a_alias" {
  zone_id = aws_route53_zone.this.zone_id
  name    = local.fqdn
  type    = "A"

  alias {
    name                   = aws_cloudfront_distribution.cdn.domain_name
    zone_id                = aws_cloudfront_distribution.cdn.hosted_zone_id
    evaluate_target_health = false
  }
}

# AAAA (ALIAS) -> CloudFront
resource "aws_route53_record" "aaaa_alias" {
  zone_id = aws_route53_zone.this.zone_id
  name    = local.fqdn
  type    = "AAAA"

  alias {
    name                   = aws_cloudfront_distribution.cdn.domain_name
    zone_id                = aws_cloudfront_distribution.cdn.hosted_zone_id
    evaluate_target_health = false
  }
}
