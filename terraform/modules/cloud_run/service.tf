resource "google_cloud_run_v2_service" "it" {
  project  = var.project_id
  name     = "${var.name_prefix}-${var.service_name}"
  location = var.region
  ingress  = "INGRESS_TRAFFIC_ALL"

  # 기본적으로 삭제 방지
  deletion_protection = false
  template {
    scaling {
      max_instance_count = 10
      # 필요시 min_instance_count 도 설정 가능
      # min_instance_count = 0
    }

    # vpc_access {
    #   connector = var.vpc_connector_id
    #   egress    = var.egress
    # }
    service_account = google_service_account.it.email
    containers {
      image = var.image_url
      dynamic "env" {
        for_each = { for k, v in var.envs : k => v if !(k == "PORT" || k == "K_SERVICE" || k == "K_REVISION" || k == "K_CONFIGURATION") }
        content {
          name  = env.key
          value = env.value
        }
      }
      ports {
        container_port = var.container_port
      }
      # startup_probe {
      #   tcp_socket {
      #     port = var.container_port
      #   }
      #   initial_delay_seconds = 30
      #   timeout_seconds       = 30
      #   period_seconds        = 3
      #   failure_threshold     = 2
      # }
      # liveness_probe {
      #   http_get {
      #     path = var.health_check_path
      #     port = var.container_port
      #   }
      # }
      resources {
        limits = {
          "cpu"    = "1"
          "memory" = "512Mi"
        }
      }
    }
  }


  traffic {
    type    = "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"
    percent = 100
  }
}

resource "google_compute_region_network_endpoint_group" "it" {
  project               = var.project_id
  name                  = "${var.name_prefix}-${var.service_name}-neg"
  region                = var.region
  network_endpoint_type = "SERVERLESS"
  cloud_run {
    service = google_cloud_run_v2_service.it.name
  }
}
# resource "google_cloud_run_service" "it" {
#   project = var.project_id

#   name     = var.service_name
#   location = var.region

#   template {
#     spec {
#       containers {
#         image = var.image_url
#         ports {
#           container_port = var.container_port
#         }
#       }
#     }
#   }

#   traffic {
#     percent         = 100
#     latest_revision = true
#   }
# }

# resource "google_cloud_run_domain_mapping" "it" {
#   count = var.domain_name != null ? 1 : 0

#   name     = var.domain_name
#   location = google_cloud_run_service.it.location

#   metadata {
#     namespace = google_cloud_run_service.it.location
#   }

#   spec {
#     route_name = google_cloud_run_service.it.name
#   }

# }
