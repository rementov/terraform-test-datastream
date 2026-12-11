terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}
provider "google" {
  project = var.project_id
  region  = var.region
}

module "datastream" {
  source                             = "../../modules/datastream"
  region                             = var.region
  source_connection_profile_id       = var.source_connection_profile_id
  destionation_connection_profile_id = var.destionation_connection_profile_id
  datastream_id                      = var.datastream_id
  datastream_display_name            = var.datastream_display_name
  sqlinstance                        = var.sqlinstance
  postgres_db                        = var.postgres_db
  postgres_username                  = var.postgres_username
  sqlpassword_google_secret_id       = var.sqlpassword_google_secret_id
  dataset_region                     = var.dataset_region
  dataset_id_prefix                  = var.dataset_id_prefix
}