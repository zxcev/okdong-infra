resource "google_compute_firewall" "allow_vpc_connector" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-vpc-connector"
  network = var.network_self_link

  allow {
    protocol = "all"
  }

  source_ranges           = [google_vpc_access_connector.private.ip_cidr_range]
  target_service_accounts = var.allow_service_accounts
}
