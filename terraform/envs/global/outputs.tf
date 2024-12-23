output "fqdn" {
  value = var.domain_name == null ? "" : google_dns_managed_zone.it[0].dns_name
}

output "domain_name" {
  value = var.domain_name == null ? "" : var.domain_name
}

output "dns_managed_zone_name" {
  value = var.domain_name == null ? "" : google_dns_managed_zone.it[0].name
}
