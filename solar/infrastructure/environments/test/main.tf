terraform {
  required_providers { google = { source = "hashicorp/google" version = "~> 5.0" } }
}
provider "google" { project = var.project; region = var.region }

module "test_vm" {
  source = "../../modules/vm-instance"
  name = "test-vm"
  project = var.project
  region = var.region
  zone = var.zone
  subnetwork = var.subnet_name
  machine_type = var.machine_type
  boot_image = var.boot_image
  disk_size_gb = var.disk_size_gb
  disk_type = var.disk_type
}

resource "google_compute_firewall" "test_fw" {
  name = "${var.network_name}-test-fw"
  network = var.network_name
  allow { protocol = "tcp"; ports = ["22","80","8080"] }
  source_ranges = ["0.0.0.0/0"]
  target_tags = ["test-vm"]
}

output "test_instance_ip" { value = module.test_vm.instance_ip }
