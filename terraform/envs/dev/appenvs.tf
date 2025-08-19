locals {
  # 백엔드에 들어갈 ENV 들이 모두 모임
  # module.backend_secrets.secrets -> config.dev.yml에 써놓은 secret key들이 모두 들어있음
  # 그래서 GCP secret manager로부터 빼와서 객체 병합해줌
  # merge = { ...module.backend_secrets.secrets, {
  #     ...
  #   }
  # }
  #
  # ENV -> 노출 되도 되는 값
  # 일부 ENV -> 자동 생성(DB_URL)
  # SECRET -> Secret Manager로부터 가져온 값
  # ---
  # 3개가 합쳐져서 backend_envs란 객체가 되어 실제 backend app에 전달됨
  backend_envs = merge(module.backend_secrets.secrets, {
    NODE_ENV                    = var.env
    JWT_EXPIRATION_TIME         = "1h"
    JWT_REFRESH_EXPIRATION_TIME = "7d"
    DB_USERNAME                 = "okdonguser"
    DB_NAME                     = "okdonguser"
    DB_HOST                     = module.sql.db_public_ip
    DB_PORT                     = "${module.sql.db_port}" # `${module.sql.db_port}`
    EMAIL                       = "okdong9197@naver.com"
    BASE_URL                    = "${var.env}.${local.domain_name}"
    # JWT_SECRET                  = module.backend_secrets.secrets["JWT_SECRET"]
    # JWT_SECRET                  = data.google_secret_manager_secret_version.jwt_secret.secret_data
    # JWT_REFRESH_SECRET = data.google_secret_manager_secret_version.jwt_refresh_secret.secret_data
    # EMAIL_PASSWORD     = data.google_secret_manager_secret_version.email_password.secret_data
    # YOUTUBE_API_KEY    = data.google_secret_manager_secret_version.youtube_api_key.secret_data
    # DB_PASSWORD        = data.google_secret_manager_secret_version.db_password.secret_data
    AWS_REGION         = "ap-northeast-2"
    AWS_ECR_URI        = "590183821954.dkr.ecr.ap-northeast-2.amazonaws.com/ok-dong-server"
    AWS_BUCKET_NAME    = "okdong-bucket"
    AWS_ACCESS_KEY     = module.backend_secrets.secrets["aws-access-key"]
    AWS_SECRET_KEY     = module.backend_secrets.secrets["aws-secret-key"]
    AWS_BUCKET_ADDRESS = "https://okdong-bucket.s3.ap-northeast-2.amazonaws.com/"

  })

  frontend_envs = merge(module.frontend_secrets.secrets, {
    APP_ENV                  = var.env
    NEXT_PUBLIC_API_PROD_URL = "https://okdong.kr/api"
    NEXT_PUBLIC_API_DEV_URL  = "https://dev.okdong.kr/api"
    NEXT_PUBLIC_FRONT_URL    = "https://dev.okdong.kr"
  })

}

