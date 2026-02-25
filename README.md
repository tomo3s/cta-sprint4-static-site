# CloudTech Sprint4 - Static Site (S3 + CloudFront + Route53 + ACM)

## Architecture
- Route53 (Hosted Zone / ALIAS)
- CloudFront (CDN)
- S3 (private origin, OAC only)
- ACM (us-east-1) for CloudFront TLS

## How to Deploy
1. Copy tfvars
   - `cp terraform.tfvars.example terraform.tfvars` (Windowsの場合はコピーでOK)
2. `terraform init`
3. `terraform apply`

## Notes
- ACM for CloudFront must be created in us-east-1.
- After apply, set registrar NS to Route53 name servers.
