locals {
  backend_envs = merge(module.backend_secrets.secrets, {
    NODE_ENV                    = var.env
    JWT_EXPIRATION_TIME         = google_runtimeconfig_variable.jwt_expiration_time.text
    JWT_REFRESH_EXPIRATION_TIME = google_runtimeconfig_variable.jwt_refresh_expiration_time.text
    DB_USERNAME                 = google_runtimeconfig_variable.db_username.text
    DB_NAME                     = google_runtimeconfig_variable.db_name.text
    DB_HOST                     = module.sql.db_private_ip_address
    DB_PORT                     = "${module.sql.db_port}" # `${module.sql.db_port}`
    EMAIL                       = google_runtimeconfig_variable.email.text
    BASE_URL                    = "${var.env}.${local.domain_name}"

    AWS_REGION         = "ap-northeast-2"
    AWS_ECR_URI        = "590183821954.dkr.ecr.ap-northeast-2.amazonaws.com/ok-dong-server"
    AWS_BUCKET_NAME    = "okdong-bucket"
    AWS_ACCESS_KEY     = "***REMOVED***"
    AWS_SECRET_KEY     = "***REMOVED***"
    AWS_BUCKET_ADDRESS = "https://okdong-bucket.s3.ap-northeast-2.amazonaws.com/"

  })

  frontend_envs = merge(module.frontend_secrets.secrets, {
    NODE_ENV = var.env
  })

}

