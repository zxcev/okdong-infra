locals {
  _roles = concat(var.roles, [
    "roles/run.admin",
    "roles/iam.serviceAccountUser",
    "roles/artifactregistry.reader",
  ])

  roles = {
    for i, role in local._roles : i => role
  }
}

resource "google_service_account" "it" {
  project      = var.project_id
  account_id   = "${var.env}-${var.service_name}-cloud-run-sa"
  display_name = "Cloud Run Service Account"
}

resource "google_project_iam_member" "it" {
  for_each = local.roles

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.it.email}"
}

