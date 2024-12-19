data "google_secret_manager_secret_version" "discord_webhook_url" {
  project = var.gcp_project_id
  secret  = "${var.env}-discord-webhook-url"
  #   version = "1"
}

data "google_secret_manager_secret_version" "jwt_secret" {
  project = var.gcp_project_id
  secret  = "${var.env}-jwt-secret"
}

data "google_secret_manager_secret_version" "jwt_refresh_secret" {
  project = var.gcp_project_id
  secret  = "${var.env}-jwt-refresh-secret"
}

data "google_secret_manager_secret_version" "email_password" {
  project = var.gcp_project_id
  secret  = "${var.env}-email-password"
}

data "google_secret_manager_secret_version" "youtube_api_key" {
  project = var.gcp_project_id
  secret  = "${var.env}-youtube-api-key"
}

data "google_secret_manager_secret_version" "db_password" {
  project = var.gcp_project_id
  secret  = "${var.env}-db-password"
}
