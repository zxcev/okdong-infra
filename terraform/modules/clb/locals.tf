locals {
  fqdn_by_env      = var.use_domain == true ? "${var.env}.${var.fqdn}" : null
  full_domain_name = var.use_domain == true ? replace(var.fqdn, "/\\.$/", "") : null
  cert_name        = var.use_domain == true ? replace(local.full_domain_name, ".", "-") : null
}
