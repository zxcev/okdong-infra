# All ingress traffic is denied by default.
# All egress traffic is allowed by default.
resource "google_compute_firewall" "allow_https" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-https"
  network = google_compute_network.it.self_link

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["0.0.0.0/0"]
  direction     = "INGRESS"
}

resource "google_compute_firewall" "allow_icmp" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-icmp"
  network = google_compute_network.it.self_link

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]
  direction     = "INGRESS"
}

resource "google_compute_firewall" "allow_http" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-http"
  network = google_compute_network.it.self_link

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  direction     = "INGRESS"
}

resource "google_compute_firewall" "allow_internal" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-internal"
  network = google_compute_network.it.self_link

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }

  source_ranges = [local.network_cidr]
  direction     = "INGRESS"
}

resource "google_compute_firewall" "allow_ssh" {
  project = var.project_id
  name    = "${var.name_prefix}-allow-ssh"
  network = google_compute_network.it.self_link

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  direction     = "INGRESS"
}
