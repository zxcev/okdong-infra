# get secret keys as json string from yaml file
# e.g. '{"value": "{\"dev-jwt-secret\":\"abc\"}"}'
data "external" "secret_keys" {
  program = ["bash", "${path.module}/read_yaml.sh", var.yaml_key, var.secret_file_path]
}

locals {
  # convert secret keys json to TF map
  # e.g. { dev-jwt-secret = "abc" }
  secret_keys = toset(yamldecode(data.external.secret_keys.result.value))
}

# fetch secrets from secret manager
data "google_secret_manager_secret_version" "all" {
  for_each = local.secret_keys
  project  = var.project_id
  secret   = "${var.env}-${each.key}"
}

data "external" "secrets" {
  program = ["bash", "${path.module}/read_yaml.sh", var.yaml_key, var.secret_file_path]
}

# convert secrets key value to UPPER_CASE
# e.g. jwt-secret -> JWT_SECRET
output "secrets" {
  sensitive = true
  value = { for k, v in data.google_secret_manager_secret_version.all :
    upper(join("_", split("-", k))) => v.secret_data
  }
}
