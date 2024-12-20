variable "secret_file_path" {
  description = "The path to the secret configuration file"
  type        = string
  nullable    = false
}

variable "yaml_key" {
  description = "The path to the secret configuration file"
  type        = string
  nullable    = false
}

variable "project_id" {
  description = "The project id"
  type        = string
  nullable    = false
}

variable "env" {
  description = "The environment"
  type        = string
  nullable    = false
}
