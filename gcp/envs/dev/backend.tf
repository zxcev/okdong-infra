terraform {
  backend "gcs" {
    bucket = "okdong-dev-asne3-tf-state"
    prefix = "terraform/state"
  }
}
