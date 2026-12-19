resource "google_compute_instance" "demo-vm" {
  name         = "my-demo-vm"
  machine_type = "e2-micro"
  zone         = "us-central1-c"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-13"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  tags = ["demo"]
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project     = "plucky-command-511816-g5"
  region      = "us-central1"
}
