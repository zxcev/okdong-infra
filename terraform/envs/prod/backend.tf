terraform {
  backend "gcs" {
    bucket = "okdong-prod-asne3-tf-state"
    prefix = "terraform/state"
  }
}
