resource "google_service_account" "cloud_sql_sa" {
  project      = var.project_id
  account_id   = "${var.env}-cloud-sql-sa"
  display_name = "${var.env} Cloud SQL Service Account"
}

resource "google_project_iam_member" "cloudsql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.cloud_sql_sa.email}"
}
# resource "google_project_iam_custom_role" "cloud_sql_custom_role" {
#   project     = var.project_id
#   role_id     = "${var.env}_cloud_sql_custom_role"
#   title       = "Cloud SQL Custom Role"
#   description = "Custom role with Cloud SQL client permissions"
#   permissions = [
#     "cloudsql.instances.connect",
#     "cloudsql.instances.get",
#     "cloudsql.instances.list",
#   ]
# }

# resource "google_project_iam_member" "cloudsql_client" {
#   project = var.project_id
#   role    = "roles/cloudsql.client"
#   member  = "serviceAccount:${google_service_account.cloud_sql_sa.email}"
# }

# resource "google_project_iam_custom_role" "allow" {
#   project = var.project_id
#   role_id = "${var.env}CloudSqlCustomRole"
#   title   = "Allow all Cloud SQL operations"
#   permissions = [
#   ]
# }

output "allow_cloud_sql_custom_role_name" {
  value = google_project_iam_member.cloudsql_client.role
}
