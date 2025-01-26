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
      ipv4_enabled    = true
      private_network = var.network_self_link
      authorized_networks {
        name  = var.network_name
        value = "0.0.0.0/0"
      }
    }
    backup_configuration {
      enabled = true
      # ONLY FOR MYSQL
      #   binary_log_enabled = true
    }
  }
}

resource "google_sql_database" "it" {
  depends_on = [google_sql_database_instance.it]
  project    = var.project_id
  name       = var.db_name
  instance   = google_sql_database_instance.it.name
}

resource "google_sql_user" "it" {
  depends_on = [google_sql_database_instance.it]
  project    = var.project_id
  name       = var.db_username
  instance   = google_sql_database_instance.it.name
  password   = var.db_password
}

resource "google_secret_manager_secret" "db_private_ip" {
  project   = var.project_id
  secret_id = "${var.env}-db-private-ip"
  labels = {
    env = var.env
  }
  replication {
    user_managed {
      replicas {
        location = var.region
      }
    }
  }
}

resource "google_secret_manager_secret_version" "db_private_ip" {
  secret      = google_secret_manager_secret.db_private_ip.id
  secret_data = google_sql_database_instance.it.private_ip_address
}

