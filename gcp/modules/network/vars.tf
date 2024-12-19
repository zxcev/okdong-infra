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

variable "az_count" {
  description = "The number of availability zones"
  type        = number
  default     = 1
}

variable "network_bits" {
  description = "The network bits"
  type        = number
  default     = 16
}

variable "subnet_bits" {
  description = "The subnet bits"
  type        = number
  default     = 20
}

variable "network_ip" {
  description = "The base network ip address"
  type        = string
  default     = "10.0.0.0"
  #   validation {
  #     condition     = can(cidrsubnet(var.network_cidr, 8, 0))
  #     error_message = "Invalid network CIDR"
  #   }
}
