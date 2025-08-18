resource "google_compute_address" "bastion_host" {
  project = var.project_id
  name    = "${var.name_prefix}-bastion-host-ip"
  region  = var.region
}

resource "tls_private_key" "bastion_host" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "google_service_account" "bastion_host" {
  project      = var.project_id
  account_id   = "${var.env}-bastion-host"
  display_name = "${var.env}-bastion-host"
}

# resource "google_project_iam_binding" "bastion_host_sql_client" {
#   project = var.project_id
#   role    = "roles/cloudsql.client"
#   members = [
#     "serviceAccount:${google_service_account.bastion_host.email}"
#   ]
# }

resource "google_compute_instance" "bastion_host" {
  allow_stopping_for_update = true

  project      = var.project_id
  name         = "${var.name_prefix}-bastion-host"
  machine_type = "e2-micro"
  zone         = "${var.region}-a"

  service_account {
    email  = google_service_account.bastion_host.email
    scopes = ["userinfo-email", "cloud-platform"]
  }

  network_interface {
    network    = var.network_name
    subnetwork = var.subnet_self_link

    access_config {
      nat_ip = google_compute_address.bastion_host.address
    }
  }
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  metadata = {
    ssh-keys = "bastion-user:${tls_private_key.bastion_host.public_key_openssh}"
  }
}


resource "google_secret_manager_secret" "bastion_host_ssh_key" {
  project   = var.project_id
  secret_id = "${var.env}-bastion-ssh-key"
  labels = {
    env = var.env
  }
  replication {
    user_managed {
      replicas {
        location = var.region
      }
    }
  }
}



resource "google_secret_manager_secret_version" "bastion_host_ssh_key" {
  secret      = google_secret_manager_secret.bastion_host_ssh_key.id
  secret_data = tls_private_key.bastion_host.private_key_pem
}

resource "google_secret_manager_secret" "bastion_host_ip" {
  project   = var.project_id
  secret_id = "${var.env}-bastion-ip"
  labels = {
    env = var.env
  }
  replication {
    user_managed {
      replicas {
        location = var.region
      }
    }
  }
}

resource "google_secret_manager_secret_version" "bastion_host_ip" {
  secret      = google_secret_manager_secret.bastion_host_ip.id
  secret_data = google_compute_address.bastion_host.address
}

