
resource "google_service_account" "github_actions_admin_sa" {
  project      = var.gcp_project_id
  account_id   = "${var.env}-github-actions-admin-sa"
  display_name = "Github Actions Admin"
}

# SA에 Artifact Registry Admin 권한 부여
resource "google_project_iam_binding" "artifact_registry_admin" {
  project = var.gcp_project_id
  role    = "roles/artifactregistry.admin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Storage Object Admin 권한 부여
resource "google_project_iam_binding" "storage_object_admin" {
  project = var.gcp_project_id
  role    = "roles/storage.objectAdmin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 IAM Service Account Admin 권한 부여
resource "google_project_iam_binding" "iam_service_account_admin" {
  project = var.gcp_project_id
  role    = "roles/iam.serviceAccountAdmin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}


# SA에 Storage Admin 권한 부여
resource "google_project_iam_binding" "storage_admin" {
  project = var.gcp_project_id
  role    = "roles/storage.admin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 App Engine Admin 권한 부여
resource "google_project_iam_binding" "app_engine_admin" {
  project = var.gcp_project_id
  role    = "roles/appengine.appAdmin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Secret Manager Admin 권한 부여
resource "google_project_iam_binding" "secret_manager_admin" {
  project = var.gcp_project_id
  role    = "roles/secretmanager.admin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Cloud SQL Admin 권한 부여
resource "google_project_iam_binding" "cloud_sql_admin" {
  project = var.gcp_project_id
  role    = "roles/cloudsql.admin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Cloud Run Admin 권한 부여
resource "google_project_iam_binding" "cloud_run_admin" {
  project = var.gcp_project_id
  role    = "roles/run.admin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Compute Load Balancer Admin 권한 부여
resource "google_project_iam_binding" "clb_admin" {
  project = var.gcp_project_id
  role    = "roles/compute.loadBalancerAdmin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Network Admin 권한 부여
resource "google_project_iam_binding" "network_admin" {
  project = var.gcp_project_id
  role    = "roles/compute.networkAdmin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 VPC Access Admin 권한 부여
resource "google_project_iam_binding" "vpc_access_admin" {
  project = var.gcp_project_id
  role    = "roles/vpcaccess.admin"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}

# SA에 Runtime Config Admin 권한 부여
resource "google_project_iam_binding" "editor" {
  project = var.gcp_project_id
  role    = "roles/editor"
  members = ["serviceAccount:${google_service_account.github_actions_admin_sa.email}"]
}
# 외부 Identity Provider(Github, AWS 등)와 GCP SA 간의 인증을 관리하는 Logical Container
# 외부 Identity Provider의 요청을 받아들여 해당 Identity가 연결된 SA의 권한을 사용할 수 있ㄱ ㅔ함
# Pool은 여러 개의 외부 Identity Provider를 가질 수 있음
# 각 Identity Provider는 Pool 내에서 고유의 이름을 가짐
# Pool은 Project 단위로 생성. 여러 개의 Project에서 동일한 Pool을 사용할 수 있음.(조직 정책에 따라 다름)
resource "google_iam_workload_identity_pool" "github_actions_admin_pool" {
  project                   = var.gcp_project_id
  workload_identity_pool_id = "github-actions-admin"
  display_name              = "Github Actions Admin"
}

# Workload Identity Pool에 Workload Identity Pool Provider를 추가
# 외부 Identity Provider의 인증 토큰을 검증하는 역할
# 검증이 정상적으로 완료되면 해당 토큰은 Workload Identity Pool에서 사용 가능
resource "google_iam_workload_identity_pool_provider" "github_actions_provider" {
  project                            = var.gcp_project_id
  workload_identity_pool_id          = google_iam_workload_identity_pool.github_actions_admin_pool.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions-admin"
  display_name                       = "Github Actions Admin"
  attribute_condition                = <<EOF
    attribute.repository == "${var.infrastructure_github_repository}" 
  EOF

  # 토큰 검증을 위한 프로토콜 설정(oidc or saml)
  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }

  attribute_mapping = {
    "google.subject"       = "assertion.sub"
    "attribute.actor"      = "assertion.actor"
    "attribute.aud"        = "assertion.aud"
    "attribute.repository" = "assertion.repository"
  }

}

# 특정 SA에 IAM Policy 바인딩
# Workload Identity Pool에서 인증된 외부 Identity가
# GCP API를 호출할 때 사용할 수 있는 권한을 부여
resource "google_service_account_iam_binding" "workload_identity_binding" {
  service_account_id = google_service_account.github_actions_admin_sa.name
  role               = "roles/iam.workloadIdentityUser"
  members = [
    # workload identity pool에서 인증된 주체임을 나타냄
    "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github_actions_admin_pool.name}/attribute.repository/${var.infrastructure_github_repository}"
  ]
}

resource "google_storage_bucket" "tf_plans" {
  project                     = var.gcp_project_id
  name                        = "${local.name_prefix}-tf-plans"
  location                    = var.gcp_region
  storage_class               = "REGIONAL"
  uniform_bucket_level_access = true
  force_destroy               = true
}
