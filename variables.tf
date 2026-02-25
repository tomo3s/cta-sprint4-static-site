variable "domain_name" {
  type        = string
  description = "使用するドメイン名（例: tmr-lab.net）"

  validation {
    condition     = can(regex("^[a-z0-9.-]+$", var.domain_name))
    error_message = "domain_name は英小文字・数字・ハイフン・ドットのみ使用可能です。"
  }
}

variable "site_subdomain" {
  type        = string
  description = "サブドメイン（例: www）。空文字ならapexドメインを使用。"
  default     = ""

  validation {
    condition     = can(regex("^[a-z0-9-]*$", var.site_subdomain))
    error_message = "site_subdomain は英小文字・数字・ハイフンのみ使用可能です。"
  }
}

locals {
  fqdn = var.site_subdomain == "" ? var.domain_name : "${var.site_subdomain}.${var.domain_name}"
}
