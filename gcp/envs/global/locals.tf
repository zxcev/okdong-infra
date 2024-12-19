locals {
  fqdn                  = var.domain_name == null ? null : "${var.domain_name}."
  dns_managed_zone_name = var.domain_name == null ? null : replace(var.domain_name, "\\.", "-")
}
