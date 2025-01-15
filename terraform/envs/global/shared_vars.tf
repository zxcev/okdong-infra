variable "env" {
  description = "The environment name"
  type        = string
  default     = "dev"
}

variable "gcp_project_id" {
  description = "The GCP project ID"
  type        = string
  nullable    = false
}

variable "gcp_region" {
  description = "The GCP region"
  type        = string
  default     = "asia-northeast3"
}

variable "base_tags" {
  default = {

  }
}


variable "infrastructure_github_repository" {
  description = "The GitHub repository name for the infrastructure"
  type        = string
  default     = "okdong-org/infrastructure"
}

variable "backend_github_repository" {
  description = "The GitHub repository name for the backend"
  type        = string
  default     = "okdong-org/backend"
}

variable "frontend_github_repository" {
  description = "The GitHub repository name for the frontend"
  type        = string
  default     = "okdong-org/frontend"
}

