terraform {
  backend "gcs" {
    bucket = "solar-flow-480714-tfstate"
    prefix = "terraform/staging"
  }
}
