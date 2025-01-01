resource "google_storage_bucket" "digger" {
  project  = var.gcp_project_id
  name     = "${local.name_prefix}-digger"
  location = var.gcp_region
}
