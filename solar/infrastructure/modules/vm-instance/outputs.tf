output "instance_self_link" { value = google_compute_instance.vm.self_link }
output "instance_ip"        { value = google_compute_instance.vm.network_interface[0].access_config[0].nat_ip }
