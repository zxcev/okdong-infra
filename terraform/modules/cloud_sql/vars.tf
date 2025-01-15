variable "project_id" {
  description = "The project ID"
  type        = string
  nullable    = false
}

variable "env" {
  description = "The environment name"
  type        = string
  nullable    = false
}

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

variable "db_username" {
  description = "The database user"
  type        = string
  nullable    = false
}

variable "db_password" {
  description = "The database password"
  type        = string
  nullable    = false
}

variable "db_name" {
  description = "The database name"
  type        = string
  nullable    = false
}

variable "db_tier" {
  description = "The database tier"
  type        = string
  default     = "db-f1-micro"
}

variable "network_self_link" {
  description = "The network self link"
  type        = string
  nullable    = false
}

# variable "network_id" {
#   description = "The network id"
#   type        = string
#   nullable    = false
# }
variable "db_type" {
  description = "The database type"
  type        = string
  default     = "POSTGRES"
}

variable "db_version" {
  description = "The database version"
  type        = number
  default     = 16
}

variable "network_name" {
  description = "The network name"
  type        = string
  nullable    = false
}

variable "service_name" {
  description = "The service name"
  type        = string
  nullable    = false
}

variable "network_prefix_length" {
  description = "The network prefix length"
  type        = number
  nullable    = false
}

variable "allowed_service_account_emails" {
  description = "Emails that are allowed service accounts"
  type        = list(string)
  default     = []
}
