resource "google_compute_firewall" "db" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-db"
  network = var.network_name

  allow {
    protocol = "tcp"
    ports    = ["${local.db_port}"]
  }

  source_ranges           = ["0.0.0.0/0"]
  target_service_accounts = var.allowed_service_account_emails
}
