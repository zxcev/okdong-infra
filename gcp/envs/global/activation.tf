resource "google_project_service" "cloud_resource_manager" {
  project                    = var.gcp_project_id
  service                    = "cloudresourcemanager.googleapis.com"
  disable_on_destroy         = false
  disable_dependent_services = true
  # depends_on                 = [google_project_service.service_usage]
}

resource "google_project_service" "service_usage" {
  project                    = var.gcp_project_id
  service                    = "serviceusage.googleapis.com"
  disable_on_destroy         = false
  disable_dependent_services = true
}

resource "google_project_service" "service_management" {
  project                    = var.gcp_project_id
  service                    = "servicemanagement.googleapis.com"
  disable_on_destroy         = false
  disable_dependent_services = true
}

resource "google_project_service" "vpc_accessor" {
  project                    = var.gcp_project_id
  service                    = "vpcaccess.googleapis.com"
  disable_on_destroy         = false
  disable_dependent_services = true
}
##################
resource "google_project_service" "compute_engine" {
  project                    = var.gcp_project_id
  service                    = "compute.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

resource "google_project_service" "cloud_run" {
  project                    = var.gcp_project_id
  service                    = "run.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
  depends_on                 = [google_project_service.compute_engine]
}

resource "google_project_service" "artifact_registry" {
  project                    = var.gcp_project_id
  service                    = "artifactregistry.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

resource "google_project_service" "cloud_sql" {
  project                    = var.gcp_project_id
  service                    = "sqladmin.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

resource "google_project_service" "iam" {
  project                    = var.gcp_project_id
  service                    = "iam.googleapis.com"
  disable_on_destroy         = false
  disable_dependent_services = true
}

resource "google_project_service" "cloud_build" {
  project                    = var.gcp_project_id
  service                    = "cloudbuild.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

resource "google_project_service" "cloud_storage" {
  project                    = var.gcp_project_id
  service                    = "storage.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

# CLOUD SQL - VCP Network 연결 위해 필요
resource "google_project_service" "servicenetworking" {
  project                    = var.gcp_project_id
  service                    = "servicenetworking.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

# Secret Manager API 활성화
resource "google_project_service" "secretmanager" {
  project                    = var.gcp_project_id
  service                    = "secretmanager.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

# Runtime Config API 활성화
resource "google_project_service" "runtimeconfig" {
  project                    = var.gcp_project_id
  service                    = "runtimeconfig.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

# KMS 활성화
resource "google_project_service" "kms" {
  project                    = var.gcp_project_id
  service                    = "cloudkms.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}
