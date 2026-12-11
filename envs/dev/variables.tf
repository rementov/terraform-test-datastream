variable "project_id" {
  default = "dev-terraform-proj"
}
variable "region" {
  default = "europe-west3"
}
variable "datastream_id" {
  default = "dev-datastream"
}
variable "datastream_display_name" {
  default = "dev-datastream"
}

variable "source_connection_profile_id" {
  default = "dev-source-connection-profile"
}

variable "destionation_connection_profile_id" {
  default = "dev-destination-connection-profile"
}

variable "sqlinstance" {
  default = "35.246.137.228"
}
variable "postgres_db" {
  default = "cloud-database"
}
variable "sqluser" {
  default = "postgres"
}
variable "sqlpassword_google_secret_id" {
  default = "dev-postgres-password"
}
variable "postgres_username" {
  default = "postgres"
}
variable "dataset_region" {
  default = "EU"
}
variable "dataset_id_prefix" {
  default = "pablo_"
}
