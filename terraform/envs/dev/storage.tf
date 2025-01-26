resource "google_storage_bucket" "bucket" {
  name = "${local.name_prefix}-bucket"

  location      = var.gcp_region
  force_destroy = false
}

resource "google_storage_bucket_iam_binding" "bucket" {
  bucket = google_storage_bucket.bucket.name
  role   = "roles/storage.objectViewer"

  members = [
    "allUsers"
  ]
}

# resource "google_compute_backend_bucket" "bucket" {
#   name        = "${local.name_prefix}-backend-bucket"
#   bucket_name = google_storage_bucket.bucket.name
# }

# resource "google_compute_url_map" "bucket" {
#   name            = "${local.name_prefix}-bucket-url-map"
#   default_service = google_compute_backend_bucket.bucket.id
# }

# resource "google_compute_target_http_proxy" "bucket" {
#   name    = "${local.name_prefix}-bucket-http-proxy"
#   url_map = google_compute_url_map.bucket.id
# }

# resource "google_compute_global_forwarding_rule" "bucket" {
#   name        = "${local.name_prefix}-bucket-forwarding-rule"
#   target      = google_compute_target_http_proxy.bucket.id
#   port_range  = "80"
#   ip_protocol = "TCP"
# }
