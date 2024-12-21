# resource "google_cloud_run_service_iam_member" "noauth" {
#   service  = google_cloud_run_service.it.name
#   location = google_cloud_run_service.it.location
#   role     = "roles/run.invoker"
#   member   = "allUsers"

# }

resource "google_cloud_run_v2_service_iam_member" "noauth" {
  project  = var.project_id
  name     = google_cloud_run_v2_service.it.name
  location = google_cloud_run_v2_service.it.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}
