resource "google_dns_record_set" "a" {
  count = var.use_domain == true ? 1 : 0

  project = var.project_id

  name         = local.fqdn_by_env
  type         = "A"
  ttl          = 300
  managed_zone = var.dns_managed_zone_name

  rrdatas = [google_compute_global_address.clb.address]
}
