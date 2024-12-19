terraform {
  backend "gcs" {
    bucket = "okdong-global-tf-state"
    prefix = "terraform/state"
  }
}
