resource "google_vpc_access_connector" "private" {
  project       = var.project_id
  name          = "${var.env}${var.connector_name}"
  region        = var.region
  network       = var.network_self_link
  ip_cidr_range = var.network_cidr

  machine_type = var.machine_type
  # min_instances = local.min_instances
  # max_instances = local.max_instances

  # Mbps
  min_throughput = local.min_throughput
  max_throughput = local.max_throughput
}
