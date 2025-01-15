variable "env" {
  description = "The env"
  type        = string
  nullable    = false
}

variable "name_prefix" {
  description = "The name prefix"
  type        = string
  nullable    = false
}

variable "project_id" {
  description = "The GCP project ID"
  type        = string
  nullable    = false
}

variable "connector_name" {
  description = "The name of the connector"
  type        = string
  nullable    = false
}

variable "region" {
  description = "The region"
  type        = string
  nullable    = false
}

variable "network_self_link" {
  description = "The network self link"
  type        = string
  nullable    = false
}

variable "network_cidr" {
  description = "The IP CIDR range"
  type        = string
  nullable    = false
}

variable "allow_service_accounts" {
  description = "The list of service accounts to allow"
  type        = list(string)
  default     = []
}

variable "machine_type" {
  description = "The machine type"
  type        = string
  default     = "e2-micro"
}

# don't set both instances and throughput
variable "min_instances" {
  description = "The minimum number of instances"
  type        = number
  default     = 2
  nullable    = true
}

variable "max_instances" {
  description = "The maximum number of instances"
  type        = number
  default     = 3
  nullable    = true
}

variable "min_throughput" {
  description = "The minimum throughput"
  type        = number
  default     = null
  nullable    = true
} # Mbps

variable "max_throughput" {
  description = "The maximum throughput"
  type        = number
  default     = null
  nullable    = true
}
