module "network" {
  source      = "../../modules/network"
  project_id  = var.gcp_project_id
  region      = var.gcp_region
  name_prefix = local.name_prefix
  shared_tags = {}
}

# BACKEND APP
module "backend_cloud_run" {
  depends_on   = [module.sql]
  source       = "../../modules/cloud_run"
  project_id   = var.gcp_project_id
  shared_tags  = local.shared_tags
  service_name = local.backend_name
  # 우리가 Artifact Registry(ECR, dockerhub 같은 GCP)에 올린 이미지 URL
  image_url = local.backend_image_url
  region    = var.gcp_region
  # Backend App의 Container Port
  container_port = local.backend_container_port
  name_prefix    = local.name_prefix
  env            = var.env
  # 여기다 우리가 만든 backend_envs를 넣어줌
  envs              = local.backend_envs
  health_check_path = "/api/healthz"
  vpc_connector_id  = module.database_vpc_connector.id
  roles = [
    module.sql.allow_cloud_sql_custom_role_name
  ]
}

# # FRONTEND APP
module "frontend_cloud_run" {
  source            = "../../modules/cloud_run"
  project_id        = var.gcp_project_id
  shared_tags       = local.shared_tags
  service_name      = local.frontend_name
  image_url         = local.frontend_image_url
  region            = var.gcp_region
  container_port    = local.frontend_container_port
  name_prefix       = local.name_prefix
  env               = var.env
  envs              = local.frontend_envs
  health_check_path = "/"
  vpc_connector_id  = module.database_vpc_connector.id
  roles = [
    module.sql.allow_cloud_sql_custom_role_name
  ]
}
module "bastion_host" {
  source = "../../modules/bastion_host"

  network_name     = module.network.network_name
  subnet_self_link = module.network.public_subnet_self_link
  name_prefix      = local.name_prefix
  env              = var.env
  region           = var.gcp_region
  project_id       = var.gcp_project_id
  shared_tags      = local.shared_tags
}

module "database_vpc_connector" {
  depends_on = [module.network]
  source     = "../../modules/vpc_connector"

  env            = var.env
  name_prefix    = local.name_prefix
  project_id     = var.gcp_project_id
  connector_name = "private"
  # 반드시 network와 겹치지 않는 사설 대역망, /28 사용
  network_cidr      = "172.16.0.0/28"
  region            = var.gcp_region
  network_self_link = module.network.network_self_link
  machine_type      = "f1-micro"
  min_throughput    = 200
  max_throughput    = 300
}


module "sql" {
  source     = "../../modules/cloud_sql"
  depends_on = [module.network]

  service_name                   = local.service_names["okdong"]
  name_prefix                    = local.name_prefix
  network_name                   = module.network.network_name
  network_self_link              = module.network.network_self_link
  network_prefix_length          = module.network.network_prefix_length
  env                            = var.env
  project_id                     = var.gcp_project_id
  db_username                    = google_runtimeconfig_variable.db_username.text
  db_password                    = module.backend_secrets.secrets["DB_PASSWORD"]
  db_name                        = google_runtimeconfig_variable.db_name.text
  region                         = var.gcp_region
  shared_tags                    = local.shared_tags
  db_tier                        = "db-f1-micro"
  allowed_service_account_emails = [module.bastion_host.service_account_email]
}

resource "google_compute_global_address" "clb" {
  project = var.gcp_project_id
  name    = "${local.name_prefix}-clb-ip"
}

module "clb" {
  depends_on = [module.frontend_cloud_run, module.backend_cloud_run]
  source     = "../../modules/clb"

  project_id            = var.gcp_project_id
  env                   = var.env
  name_prefix           = local.name_prefix
  region                = var.gcp_region
  shared_tags           = local.shared_tags
  use_domain            = true
  clb_ip                = google_compute_global_address.clb.address
  domain_name           = data.terraform_remote_state.global.outputs.domain_name
  fqdn                  = data.terraform_remote_state.global.outputs.fqdn
  dns_managed_zone_name = data.terraform_remote_state.global.outputs.dns_managed_zone_name
  # cloud_run_network_endpoint_group_id = module.backend_cloud_run.cloud_run_network_endpoint_group_id
  frontend_group_id = module.frontend_cloud_run.cloud_run_network_endpoint_group_id
  backend_group_id  = module.backend_cloud_run.cloud_run_network_endpoint_group_id
}


output "domain_name" {
  value = local.domain_name
}


# resource "google_project_iam_member" "default_service_account_editor" {
#   project = "333733360711"                                                           # 프로젝트 번호
#   role    = "roles/editor"                                                           # Editor 역할 부여
#   member  = "serviceAccount:${var.gcp_project_id}@cloudservices.gserviceaccount.com" # 기본 서비스 계정 이메일
# }
