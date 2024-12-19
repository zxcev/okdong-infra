variable "shared_tags" {
  description = "The shared tags"
  type        = map(string)
  nullable    = false
}

variable "name_prefix" {
  description = "The name prefix"
  type        = string
  nullable    = false
}

variable "region" {
  description = "The region"
  type        = string
  nullable    = false
}

variable "repo_name" {
  description = "The name of the repository"
  type        = string
  nullable    = false
}

variable "project_id" {
  description = "The project ID"
  type        = string
  nullable    = false
}
