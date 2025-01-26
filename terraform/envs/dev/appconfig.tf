# # resource "google_secret_manager_secret_version" "it" {
# #   for_each = local.secret_keys

# #   secret = google_secret_manager_secret.it[each.key].id
# #   # ""은 사용 못 함 -> payload error
# #   secret_data = try(var.remote_state.secret[each.key], "init")

# # }

# resource "google_runtimeconfig_config" "app" {
#   provider = google-beta
#   project  = var.gcp_project_id
#   name     = "${var.env}-app"
# }

# ###############################################
# resource "google_runtimeconfig_variable" "jwt_expiration_time" {
#   provider = google-beta
#   parent   = google_runtimeconfig_config.app.name
#   # dev-jwt-expiration-time
#   # prod-jwt-expiration-time
#   name = "${var.env}-jwt-expiration-time"
#   text = "1h"
# }

# resource "google_runtimeconfig_variable" "jwt_refresh_expiration_time" {
#   provider = google-beta
#   parent   = google_runtimeconfig_config.app.name
#   name     = "${var.env}-jwt-refresh-expiration-time"
#   text     = "7d"
# }

# resource "google_runtimeconfig_variable" "db_username" {
#   provider = google-beta
#   parent   = google_runtimeconfig_config.app.name
#   name     = "${var.env}-db-username"
#   text     = "okdonguser"
# }

# resource "google_runtimeconfig_variable" "db_name" {
#   provider = google-beta
#   parent   = google_runtimeconfig_config.app.name
#   name     = "${var.env}-db-name"
#   text     = "okdonguser"
# }

# resource "google_runtimeconfig_variable" "email" {
#   provider = google-beta
#   parent   = google_runtimeconfig_config.app.name
#   # KEY
#   name = "${var.env}-email"
#   # VALUE
#   text = "okdong9197@naver.com"
# }


# #####################################################
# # ENV 추가가 필요한 경우 이어서 작성
