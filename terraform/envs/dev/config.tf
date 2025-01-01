data "local_file" "config" {
  filename = "${path.module}/config/config.dev.yml"
}


# data "external" "file_hash" {
#   program = ["sh", "-c", "echo -n '${data.local_file.config.content}' | sha256sum | awk '{print $1}'"]
# }

# resource "null_resource" "config_changed" {
#   triggers = {
#     file_hash = data.external.file_hash.result
#   }

#   provisioner "local-exec" {
#     command = "echo 'File has changed!'"
#   }
# }

locals {

  _artifact_registry_url = module.artifact_registry.artifact_registry_url
  config                 = yamldecode(data.local_file.config.content)
  frontend_image         = local.config.region.asne3.repository.frontend.name
  frontend_tag           = local.config.region.asne3.repository.frontend.tag
  backend_name           = local.config.region.asne3.repository.backend.name
  backend_tag            = local.config.region.asne3.repository.backend.tag
  backend_image_url      = "${local._artifact_registry_url}/${local.backend_name}:${local.backend_tag}"
  backend_port           = 80
  backend_container_port = 3000
  domain_name            = data.terraform_remote_state.global.outputs.domain_name != null ? data.terraform_remote_state.global.outputs.domain_name : "${module.clb.addr}"

}

module "backend_secrets" {
  source = "../../modules/secrets"

  # config_keys             = ["repository", local.backend_name]
  project_id       = var.gcp_project_id
  env              = var.env
  secret_file_path = "${path.module}/config/config.dev.yml"
  yaml_key         = ".region.asne3.repository.backend.secret-keys"
}

output "backend_secrets" {
  sensitive = true
  value     = module.backend_secrets.secrets
}
