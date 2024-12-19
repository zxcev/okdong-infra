resource "google_artifact_registry_repository" "it" {
  provider      = google-beta
  project       = var.project_id
  format        = "DOCKER"
  location      = var.region
  repository_id = var.repo_name

  docker_config {
    immutable_tags = false
  }
  # not supported yet
  # cleanup_policies {
  #   id     = "delete-old-images"
  #   action = "DELETE"

  #   most_recent_versions {
  #     keep_count = 50
  #   }
  # }
}
