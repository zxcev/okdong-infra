output "db_private_ip_address" {
  value = google_sql_database_instance.it.private_ip_address
}

output "db_port" {
  value = local.db_port
}

output "db_private_ip" {
  value = google_sql_database_instance.it.private_ip_address
}
