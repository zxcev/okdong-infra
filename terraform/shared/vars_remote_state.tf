variable "remote_state" {
  default = {
    global = {
      bucket = "okdong-global-tf-state"
      prefix = "terraform/state"
    }
    dev_asne3 = {
      bucket = "okdong-dev-asne3-tf-state"
      prefix = "terraform/state"
    }
    prod_asne3 = {
      bucket = "okdong-prod-asne3-tf-state"
      prefix = "terraform/state"
    }
  }
}
