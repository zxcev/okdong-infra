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

variable "network_name" {
  description = "The name of the network"
  type        = string
  nullable    = false
}

variable "subnet_self_link" {
  description = "The self link of the sub network"
  type        = string
  nullable    = false
}
