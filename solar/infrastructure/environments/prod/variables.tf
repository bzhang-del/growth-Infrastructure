variable "project" { default = "solar-flow-480714" }
variable "region"  { default = "us-central1" }
variable "zone"    { default = "us-central1-a" }
variable "network_name" { default = "solar-shared-vpc" }
variable "subnet_name" { default = "solar-shared-vpc-prod" }
variable "machine_type" { default = "e2-standard-4" }
variable "boot_image" { default = "debian-cloud/debian-11" }
variable "disk_size_gb" { type = number default = 50 }
variable "disk_type" { default = "pd-ssd" }
variable "target_size" { type = number default = 2 }
variable "app_port" { type = number default = 8080 }
