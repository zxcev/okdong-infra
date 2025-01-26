output "db_private_ip_address" {
  value = google_sql_database_instance.it.private_ip_address
}

output "db_port" {
  value = local.db_port
}

output "db_private_ip" {
  value = google_sql_database_instance.it.private_ip_address
}

output "db_conn_name" {
  value = google_sql_database_instance.it.connection_name
}
output "db_public_ip" {
  value = google_sql_database_instance.it.public_ip_address
}
