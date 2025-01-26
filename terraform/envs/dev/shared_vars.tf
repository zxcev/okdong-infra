variable "env" {
  description = "The environment name"
  type        = string
  default     = "prod"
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
