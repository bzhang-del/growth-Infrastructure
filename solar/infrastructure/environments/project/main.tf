terraform {
  required_providers { google = { source = "hashicorp/google" version = "~> 5.0" } }
}
provider "google" { project = var.project; region = var.region }

resource "google_compute_network" "shared_vpc" {
  name = var.network_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "dev" {
  name = "${var.network_name}-dev"
  ip_cidr_range = var.dev_subnet_cidr
  region = var.region
  network = google_compute_network.shared_vpc.id
}
resource "google_compute_subnetwork" "test" {
  name = "${var.network_name}-test"
  ip_cidr_range = var.test_subnet_cidr
  region = var.region
  network = google_compute_network.shared_vpc.id
}
resource "google_compute_subnetwork" "staging" {
  name = "${var.network_name}-staging"
  ip_cidr_range = var.staging_subnet_cidr
  region = var.region
  network = google_compute_network.shared_vpc.id
}
resource "google_compute_subnetwork" "prod" {
  name = "${var.network_name}-prod"
  ip_cidr_range = var.prod_subnet_cidr
  region = var.region
  network = google_compute_network.shared_vpc.id
}

# Create 4 firewall rules (one per env)
resource "google_compute_firewall" "fw_dev" {
  name = "${var.network_name}-dev-fw"
  network = google_compute_network.shared_vpc.name
  allow { protocol = "tcp"; ports = ["22","80","8080"] }
  source_ranges = ["0.0.0.0/0"]
}
resource "google_compute_firewall" "fw_test" {
  name = "${var.network_name}-test-fw"
  network = google_compute_network.shared_vpc.name
  allow { protocol = "tcp"; ports = ["22","80","8080"] }
  source_ranges = ["0.0.0.0/0"]
}
resource "google_compute_firewall" "fw_staging" {
  name = "${var.network_name}-staging-fw"
  network = google_compute_network.shared_vpc.name
  allow { protocol = "tcp"; ports = ["22","80","8080"] }
  source_ranges = ["0.0.0.0/0"]
}
resource "google_compute_firewall" "fw_prod" {
  name = "${var.network_name}-prod-fw"
  network = google_compute_network.shared_vpc.name
  allow { protocol = "tcp"; ports = ["22","80","8080"] }
  source_ranges = ["0.0.0.0/0"]
}

output "network_name" { value = google_compute_network.shared_vpc.name }
output "dev_subnet" { value = google_compute_subnetwork.dev.name }
output "test_subnet" { value = google_compute_subnetwork.test.name }
output "staging_subnet" { value = google_compute_subnetwork.staging.name }
output "prod_subnet" { value = google_compute_subnetwork.prod.name }
