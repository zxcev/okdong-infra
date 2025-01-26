output "network_name" {
  value = google_compute_network.it.name
}

output "network_self_link" {
  value = google_compute_network.it.self_link
}

output "public_subnet" {
  value = google_compute_subnetwork.public
}

output "network_prefix_length" {
  value = var.network_bits
}

output "network_cidr" {
  value = local.network_cidr
}

output "public_subnet_name" {
  value = google_compute_subnetwork.public.name
}

output "public_subnet_self_link" {
  value = google_compute_subnetwork.public.self_link

}

