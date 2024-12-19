resource "google_compute_network" "it" {
  project                 = var.project_id
  name                    = "${var.name_prefix}-network"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
  lifecycle {
    create_before_destroy = true
  }
}

# only contains available azs
# data "google_compute_zones" "available" {
#   region = var.region
# }

locals {
  # _all_az_names = data.google_compute_zones.available.names
  # _max_az_count = length(local._all_az_names)

  network_cidr = "${var.network_ip}/${var.network_bits}"
  newbits      = var.subnet_bits - var.network_bits
  host_bits    = 32 - var.network_bits

  # az_count = min(var.az_count, local._max_az_count)
  # azs      = slice(local._all_az_names, 0, local.az_count)

  # GCP reserves 0, 1, 2, 3, 255
  public_cidr   = cidrsubnet(local.network_cidr, local.newbits, 0)
  private_cidr  = cidrsubnet(local.network_cidr, local.newbits, 1)
  database_cidr = cidrsubnet(local.network_cidr, local.newbits, 2)

}

resource "google_compute_subnetwork" "public" {
  project = var.project_id
  name    = "${var.name_prefix}-public-subnet"
  network = google_compute_network.it.id

  ip_cidr_range = local.public_cidr
  stack_type    = "IPV4_ONLY"
  region        = var.region
}

resource "google_compute_subnetwork" "private" {
  project = var.project_id
  name    = "${var.name_prefix}-private-subnet"
  network = google_compute_network.it.id

  ip_cidr_range = local.private_cidr
  stack_type    = "IPV4_ONLY"
  region        = var.region
}

resource "google_compute_subnetwork" "database" {
  project = var.project_id
  name    = "${var.name_prefix}-database-subnet"
  network = google_compute_network.it.id

  ip_cidr_range = local.database_cidr
  stack_type    = "IPV4_ONLY"
  region        = var.region
}

# output "azs" {
#   value = data.google_compute_zones.available.names
# }
