output "cloud_run_service_url" {
  value = google_cloud_run_v2_service.it.uri
}

output "cloud_run_network_endpoint_group_id" {
  value = google_compute_region_network_endpoint_group.it.id
}

output "cloud_run_service_account_email" {
  value = google_service_account.it.email
}
