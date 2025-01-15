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

variable "use_domain" {
  description = "Whether to use a domain"
  type        = bool
  default     = true
}

variable "fqdn" {
  description = "The fully qualified domain name"
  type        = string
  default     = null
  validation {
    condition     = var.use_domain == true || var.fqdn == null
    error_message = "The fqdn must be set when use_domain is true"
  }
}

variable "domain_name" {
  description = "The domain name"
  type        = string
  default     = null
  validation {
    condition     = var.use_domain == true || var.domain_name == null
    error_message = "The domain_name must be set when use_domain is true"
  }
}

variable "dns_managed_zone_name" {
  description = "The DNS managed zone name"
  type        = string
  default     = null
  validation {
    condition     = var.use_domain == true || var.dns_managed_zone_name == null
    error_message = "The dns_managed_zone_name must be set when use_domain is true"
  }
}

variable "backend_group_id" {
  description = "The Cloud Run network endpoint group ID"
  type        = string
  nullable    = false
}

variable "frontend_group_id" {
  description = "The Cloud Run network endpoint group ID"
  type        = string
  nullable    = false
}

variable "clb_ip" {
  description = "The IP address of the CLB"
  type        = string
  nullable    = false
}
