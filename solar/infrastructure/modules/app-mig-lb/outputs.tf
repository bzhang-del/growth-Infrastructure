output "instance_template" { value = google_compute_instance_template.tmpl.name }
output "mig_name" { value = google_compute_region_instance_group_manager.mig.name }
output "lb_forwarding_rule" { value = google_compute_global_forwarding_rule.fwd.name }
