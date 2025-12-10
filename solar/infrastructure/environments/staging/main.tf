terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project
  region  = var.region
}

module "staging_vm" {
  source = "../../modules/vm-instance"

  name      = "staging-vm"
  project   = var.project
  region    = var.region
  zone      = var.zone
  subnetwork = var.subnet_name

  machine_type = var.machine_type
  boot_image   = var.boot_image

  disk_size_gb = var.disk_size_gb
  disk_type    = var.disk_type

  enable_snapshot = true
  snapshot_start_time = "03:00"
  snapshot_retention_days = 7
}

output "staging_instance_ip" {
  value = module.staging_vm.instance_ip
}
