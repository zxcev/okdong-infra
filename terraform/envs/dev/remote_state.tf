data "terraform_remote_state" "global" {
  backend = "gcs"
  config = {
    bucket = var.remote_state.global.bucket
    prefix = "terraform/state"
  }
}
