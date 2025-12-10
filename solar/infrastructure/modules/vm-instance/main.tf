resource "google_compute_disk" "data_disk" {
  name = "${var.name}-pd"
  type = var.disk_type
  size = var.disk_size_gb
  zone = var.zone
}

resource "google_compute_instance" "vm" {
  name         = var.name
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params { image = var.boot_image }
  }

  network_interface {
    subnetwork = var.subnetwork
    access_config {}
  }

  attached_disk { source = google_compute_disk.data_disk.id, mode = "READ_WRITE" }

  metadata = var.metadata
}

output "instance_name" { value = google_compute_instance.vm.name }
output "instance_ip"   { value = google_compute_instance.vm.network_interface[0].access_config[0].nat_ip }
output "disk_name"     { value = google_compute_disk.data_disk.name }
