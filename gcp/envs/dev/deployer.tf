
resource "google_service_account" "github_actions_sa" {
  project      = var.gcp_project_id
  account_id   = "${var.env}-github-actions-sa"
  display_name = "Github Actions"
}

# SA에 Artifact Registry Write 권한 부여
resource "google_project_iam_binding" "artifact_registry_writer" {
  project = var.gcp_project_id
  role    = "roles/artifactregistry.writer"
  members = ["serviceAccount:${google_service_account.github_actions_sa.email}"]
}

# 3. Artifact Registry read 권한 부여
resource "google_project_iam_binding" "artifact_registry_reader" {
  project = var.gcp_project_id
  role    = "roles/artifactregistry.reader"
  members = ["serviceAccount:${google_service_account.github_actions_sa.email}"]
}

# 외부 Identity Provider(Github, AWS 등)와 GCP SA 간의 인증을 관리하는 Logical Container
# 외부 Identity Provider의 요청을 받아들여 해당 Identity가 연결된 SA의 권한을 사용할 수 있ㄱ ㅔ함
# Pool은 여러 개의 외부 Identity Provider를 가질 수 있음
# 각 Identity Provider는 Pool 내에서 고유의 이름을 가짐
# Pool은 Project 단위로 생성. 여러 개의 Project에서 동일한 Pool을 사용할 수 있음.(조직 정책에 따라 다름)
resource "google_iam_workload_identity_pool" "github_actions_pool" {
  project                   = var.gcp_project_id
  workload_identity_pool_id = "github-actions"
  display_name              = "Github Actions"
}

variable "backend_github_repository" {
  description = "The GitHub repository name for the backend"
  type        = string
  default     = "okdong-org/backend"
}

# Workload Identity Pool에 Workload Identity Pool Provider를 추가
# 외부 Identity Provider의 인증 토큰을 검증하는 역할
# 검증이 정상적으로 완료되면 해당 토큰은 Workload Identity Pool에서 사용 가능
resource "google_iam_workload_identity_pool_provider" "github_actions_provider" {
  project                            = var.gcp_project_id
  workload_identity_pool_id          = google_iam_workload_identity_pool.github_actions_pool.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions"
  display_name                       = "Github Actions"
  attribute_condition                = <<EOF
    attribute.repository == "${var.backend_github_repository}" 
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
  service_account_id = google_service_account.github_actions_sa.name
  role               = "roles/iam.workloadIdentityUser"
  members = [
    # workload identity pool에서 인증된 주체임을 나타냄
    "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github_actions_pool.name}/attribute.repository/${var.backend_github_repository}"
  ]
}
