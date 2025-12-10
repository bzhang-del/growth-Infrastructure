terraform { required_providers { google = { source = "hashicorp/google" version = "~> 5.0" } } }
provider "google" { project = var.project; region = var.region }

module "prod_app" {
  source = "../../modules/app-mig-lb"
  env_name = "prod"
  project = var.project
  region  = var.region
  zone    = var.zone
  subnetwork = var.subnet_name
  machine_type = var.machine_type
  boot_image = var.boot_image
  target_size = var.target_size
  app_port = var.app_port
}

resource "google_compute_firewall" "prod_fw" {
  name = "${var.network_name}-prod-fw"
  network = var.network_name
  allow { protocol = "tcp"; ports = ["22","80","8080"] }
  source_ranges = ["0.0.0.0/0"]
  target_tags = ["prod-vm"]
}

output "prod_lb_forwarding_rule" { value = module.prod_app.lb_forwarding_rule }

