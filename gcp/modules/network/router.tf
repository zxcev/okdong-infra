resource "google_compute_router" "it" {
  project = var.project_id
  name    = "${var.name_prefix}-router"
  network = google_compute_network.it.self_link
  region  = var.region
}

resource "google_compute_address" "nat" {
  project = var.project_id
  name    = "${var.name_prefix}-nat-ip"
  region  = var.region

  lifecycle {
    create_before_destroy = true
  }
}

resource "google_compute_router_nat" "it" {
  project = var.project_id
  name    = "${var.name_prefix}-nat"
  router  = google_compute_router.it.name
  region  = var.region
  # MANUAL_ONLY, AUTO_ONLY
  nat_ip_allocate_option = "MANUAL_ONLY"
  nat_ips                = [google_compute_address.nat.self_link]
  # ALL_SUBNETWORKS_ALL_IP_RANGES: 모든 범위의 subnet에 NAT 적용
  # LIST_OF_SUBNETWORKS: 특정 subnet에 NAT 적용, subnet block 필요
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  subnetwork {
    name                    = google_compute_subnetwork.private.name
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  log_config {
    enable = true
    filter = "ALL"
  }
}

