locals {
  name_prefix = "${var.env}-${var.gcp_region}"
  shared_tags = {

  }

  service_names = {
    okdong = "okdong"
  }

  env = "dev"
}
