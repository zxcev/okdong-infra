locals {
  domain_name_prefix = var.env == "prod" ? "" : "${var.env}."
  fqdn_by_env        = var.use_domain == true ? "${local.domain_name_prefix}${var.fqdn}" : null
  full_domain_name   = var.use_domain == true ? replace(local.fqdn_by_env, "/\\.$/", "") : null
  cert_name          = var.use_domain == true ? replace(local.full_domain_name, ".", "-") : null

  protocol = var.use_domain == true ? "https" : "http"
}
