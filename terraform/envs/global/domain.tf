resource "google_dns_managed_zone" "it" {
  count = var.domain_name == null ? 0 : 1

  project    = var.gcp_project_id
  name       = local.dns_managed_zone_name
  dns_name   = local.fqdn
  visibility = "public"

  cloud_logging_config {
    enable_logging = true
  }
}

