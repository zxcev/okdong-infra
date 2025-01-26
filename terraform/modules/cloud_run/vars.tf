variable "env" {
  description = "The environment"
  type        = string
  nullable    = false
}

variable "project_id" {
  description = "The project ID"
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

variable "domain_name" {
  description = "The domain name"
  type        = string
  default     = null
}

variable "service_name" {
  description = "The name of the service"
  type        = string
  nullable    = false
}

variable "container_port" {
  description = "The container port"
  type        = number
  nullable    = false
}

variable "image_url" {
  description = "The container image URL"
  type        = string
  nullable    = false
}

variable "envs" {
  description = "The environment variables"
  type        = map(string)
  default     = {}
}

variable "roles" {
  description = "The roles"
  type        = list(string)
  default     = []
}
variable "health_check_path" {
  description = "The health check path"
  type        = string
  nullable    = false
}

# variable "vpc_connector_id" {
#   description = "The VPC connector id"
#   type        = string
#   nullable    = false
# }

variable "egress" {
  description = "The egress settings"
  type        = string
  default     = "ALL_TRAFFIC"
  validation {
    condition     = can(regex("^(ALL_TRAFFIC|PRIVATE_RANGES_ONLY)$", var.egress))
    error_message = "The egress settings must be either ALL_TRAFFIC or PRIVATE_RANGES_ONLY"
  }
}
