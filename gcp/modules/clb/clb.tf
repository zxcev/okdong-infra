resource "google_compute_global_address" "clb" {
  project = var.project_id
  name    = "${var.name_prefix}-clb-ip"
}

resource "google_compute_backend_service" "it" {
  project = var.project_id

  name                  = "${var.name_prefix}-backend-service"
  load_balancing_scheme = "EXTERNAL"
  protocol              = "HTTP"
  # Serverless Network Endpoint Group 사용 시
  # Backend에 Health Check 설정 불가
  # health_checks = [google_compute_health_check.http.id]
  # security_policy = 

  backend {
    group = var.cloud_run_network_endpoint_group_id
  }

  log_config {
    enable      = true
    sample_rate = 1.0
  }
}

resource "google_compute_health_check" "http" {
  project = var.project_id
  name    = "${var.name_prefix}-http-health-check"

  http_health_check {
    request_path = "/"
    port         = 80
  }

  check_interval_sec  = 30
  timeout_sec         = 30
  healthy_threshold   = 3
  unhealthy_threshold = 3
}

resource "google_compute_url_map" "it" {
  project         = var.project_id
  name            = "${var.name_prefix}-url-map"
  default_service = google_compute_backend_service.it.id
}

resource "google_compute_target_http_proxy" "http" {
  project = var.project_id
  name    = "${var.name_prefix}-http-proxy"
  url_map = google_compute_url_map.it.id
}

resource "google_compute_global_forwarding_rule" "http" {
  project     = var.project_id
  name        = "${var.name_prefix}-http-forwarding-rule"
  target      = google_compute_target_http_proxy.http.self_link
  ip_address  = google_compute_global_address.clb.address
  port_range  = "80"
  ip_protocol = "TCP"
}

resource "google_compute_target_https_proxy" "https" {
  count = var.use_domain == true ? 1 : 0

  project          = var.project_id
  name             = "${var.name_prefix}-https-proxy"
  ssl_certificates = [google_compute_managed_ssl_certificate.cert[0].id]
  url_map          = google_compute_url_map.it.id
}

resource "google_compute_global_forwarding_rule" "https" {
  count = var.use_domain == true ? 1 : 0

  project     = var.project_id
  name        = "${var.name_prefix}-https-forwarding-rule"
  target      = google_compute_target_https_proxy.https[0].self_link
  ip_address  = google_compute_global_address.clb.address
  port_range  = "443"
  ip_protocol = "TCP"
}
