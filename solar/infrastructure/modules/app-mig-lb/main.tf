// Simple app-mig-lb module (managed instance group + HTTP LB)
// Note: customize as needed for your production scaling and health checks.

resource "google_compute_instance_template" "tmpl" {
  name_prefix = "${var.env_name}-tmpl-"
  machine_type = var.machine_type

  disk {
    source_image = var.boot_image
    auto_delete  = true
    boot         = true
  }

  network_interface {
    subnetwork = var.subnetwork
  }

  metadata = var.metadata
}

resource "google_compute_region_instance_group_manager" "mig" {
  name = "${var.env_name}-mig"
  region = var.region
  version {
    instance_template = google_compute_instance_template.tmpl.self_link
  }
  base_instance_name = "${var.env_name}-instance"
  target_size = var.target_size
}

resource "google_compute_health_check" "hc" {
  name = "${var.env_name}-hc"
  http_health_check { port = var.app_port }
}

resource "google_compute_backend_service" "backend" {
  name = "${var.env_name}-backend"
  protocol = "HTTP"
  health_checks = [google_compute_health_check.hc.self_link]
}

resource "google_compute_url_map" "urlmap" {
  name = "${var.env_name}-urlmap"
  default_service = google_compute_backend_service.backend.self_link
}

resource "google_compute_target_http_proxy" "proxy" {
  name = "${var.env_name}-http-proxy"
  url_map = google_compute_url_map.urlmap.self_link
}

resource "google_compute_global_forwarding_rule" "fwd" {
  name = "${var.env_name}-fwd"
  target = google_compute_target_http_proxy.proxy.self_link
  port_range = "80"
  load_balancing_scheme = "EXTERNAL"
}

output "mig_name" { value = google_compute_region_instance_group_manager.mig.name }
output "lb_forwarding_rule" { value = google_compute_global_forwarding_rule.fwd.name }
