variable "project" { default = "solar-flow-480714" }
variable "region"  { default = "us-central1" }
variable "zone"    { default = "us-central1-a" }
variable "network_name" { default = "solar-shared-vpc" }
variable "subnet_name" { default = "solar-shared-vpc-test" }
variable "machine_type" { default = "e2-medium" }
variable "boot_image" { default = "debian-cloud/debian-11" }
variable "disk_size_gb" { type = number default = 20 }
variable "disk_type" { default = "pd-standard" }
