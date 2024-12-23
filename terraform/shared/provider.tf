terraform {
  required_version = "~>1.9"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~>6.0"
    }
  }
}

provider "google-beta" {
  access_token = env("GOOGLE_OAUTH_ACCESS_TOKEN")
  project      = var.gcp_project_id
  region       = var.gcp_region
}
