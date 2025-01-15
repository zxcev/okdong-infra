output "bastion_host_ip" {
  value = google_compute_address.bastion_host.address
}

output "service_account_email" {
  value = google_service_account.bastion_host.email
}
