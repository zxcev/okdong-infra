resource "google_sql_database_instance" "it" {
  project             = var.project_id
  name                = "${local.name_prefix}-db-instance"
  database_version    = local.db
  region              = var.region
  deletion_protection = false
  # PORT 자동으로 입력

  settings {
    tier                  = var.db_tier
    edition               = "ENTERPRISE"
    availability_type     = "REGIONAL"
    disk_autoresize       = true
    disk_autoresize_limit = 20
    disk_size             = 10
    disk_type             = "PD_SSD"

    ip_configuration {
      # disable public ip
      ipv4_enabled    = false
      private_network = var.network_self_link
      #   authorized_networks {
      #     name  = "default"
      #     value = "0.0.0.0/0"
      #   }
    }
    backup_configuration {
      enabled = true
      # ONLY FOR MYSQL
      #   binary_log_enabled = true
    }
  }
}

resource "google_sql_database" "it" {
  project  = var.project_id
  name     = var.db_name
  instance = google_sql_database_instance.it.name
}

resource "google_sql_user" "it" {
  project  = var.project_id
  name     = var.db_username
  instance = google_sql_database_instance.it.name
  password = var.db_password
}
