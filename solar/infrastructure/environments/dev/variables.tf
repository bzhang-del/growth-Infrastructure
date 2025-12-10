variable "env_name" {
  type    = string
  default = "solar-flow-dev"
}

variable "project" {
  type    = string
  default = "solar-flow-480714"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

variable "network_name" {
  type    = string
  default = "dev-test-shared-vpc"
}

variable "use_shared_network" {
  type    = bool
  default = true
}

variable "machine_type" {
  type    = string
  default = "e2-medium"
}

variable "boot_image" {
  type    = string
  default = "debian-cloud/debian-11"
}

variable "app_port" {
  type    = number
  default = 8080
}

variable "target_size" {
  type    = number
  default = 1
}

variable "min_replicas" {
  type    = number
  default = 1
}

variable "max_replicas" {
  type    = number
  default = 5
}

variable "cpu_target" {
  type    = number
  default = 0.6
}

variable "port_name" {
  type    = string
  default = "dokploy"
}

variable "subnet_name" {
  type = string
  default = "solar-shared-vpc-dev-subnet"
}

variable "disk_size_gb" { type = number default = 20 }
variable "disk_type" { default = "pd-standard" }
