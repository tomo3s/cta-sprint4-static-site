terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

# 東京リージョン（S3 / Route53レコードなど）
provider "aws" {
  region = "ap-northeast-1"
}

# CloudFront用ACMは us-east-1 必須
provider "aws" {
  alias  = "use1"
  region = "us-east-1"
}
