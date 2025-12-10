variable "env_name" {}
variable "project" {}
variable "region" { default = "us-central1" }
variable "zone" { default = "us-central1-a" }
variable "subnetwork" {}
variable "machine_type" { default = "e2-medium" }
variable "boot_image" { default = "debian-cloud/debian-11" }
variable "target_size" { type = number default = 1 }
variable "app_port" { type = number default = 8080 }
variable "metadata" { type = map(string) default = {} }
