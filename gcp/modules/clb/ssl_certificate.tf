resource "google_compute_managed_ssl_certificate" "cert" {
  count = var.use_domain == true ? 1 : 0

  project = var.project_id

  name = local.cert_name
  managed {
    domains = [local.fqdn_by_env]
  }
  lifecycle {
    create_before_destroy = true
  }
}


output "cert_name" {
  value = var.use_domain == true ? local.cert_name : null
}
