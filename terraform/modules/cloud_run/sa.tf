locals {
  _roles = toset(concat(var.roles, [
    "roles/run.admin",
    "roles/iam.serviceAccountUser",
    "roles/artifactregistry.reader",
    "roles/cloudsql.client",
    "roles/storage.objectViewer",
    "roles/storage.objectAdmin"
  ]))

  unique_roles = distinct(local._roles)

  roles = {
    for i, role in local.unique_roles : i => role
  }
}

resource "google_service_account" "it" {
  project      = var.project_id
  account_id   = "${var.env}-${var.service_name}-cloud-run-sa"
  display_name = "${var.env} Cloud Run Service Account"
}

resource "google_project_iam_member" "it" {
  for_each = local.roles

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.it.email}"
}
