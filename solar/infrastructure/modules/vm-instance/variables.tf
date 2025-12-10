variable "name" {}
variable "project" {}
variable "region" { default = "us-central1" }
variable "zone" { default = "us-central1-a" }
variable "subnetwork" {}
variable "machine_type" { default = "e2-medium" }
variable "boot_image" { default = "debian-cloud/debian-11" }
variable "disk_size_gb" { type = number default = 20 }
variable "disk_type" { default = "pd-standard" }
variable "enable_snapshot" { type = bool default = false }
variable "metadata" { type = map(string) default = {} }
