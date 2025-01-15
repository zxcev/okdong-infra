module "artifact_registry" {
  source = "../../modules/artifact_registry"

  project_id  = var.gcp_project_id
  repo_name   = "okdong"
  name_prefix = local.name_prefix
  region      = var.gcp_region
  shared_tags = local.shared_tags
}

output "artifact_registry_url" {
  value = module.artifact_registry.artifact_registry_url
}
