data "google_secret_manager_secret_version" "sqlpassword" {
  secret = var.sqlpassword_google_secret_id
  version = "latest"
}


resource "google_datastream_connection_profile" "source_connection_profile" {
  connection_profile_id = var.source_connection_profile_id
  display_name = var.source_connection_profile_id
  location = var.region
  postgresql_profile {
    hostname = var.sqlinstance
    database = var.postgres_db
    username = var.postgres_username
    password = data.google_secret_manager_secret_version.sqlpassword.secret_data
  }
  
}

resource "google_datastream_connection_profile" "destination_connection_profile" {
 connection_profile_id = var.destionation_connection_profile_id
 display_name = var.destionation_connection_profile_id
 location = var.region
 bigquery_profile {
    
  }
}

resource  "google_datastream_stream" "datastream" {
    stream_id = var.datastream_id
    display_name = var.datastream_display_name
    location = var.region
    
    source_config {
        source_connection_profile = google_datastream_connection_profile.source_connection_profile.id
        postgresql_source_config {
          publication = "postgres_publication"
          replication_slot = "postgres_replication"
          include_objects {
            postgresql_schemas { 
                schema = "public" 
                postgresql_tables {
                    table = "table_1"
                }
                
            }
            
          }
        }
    }
    destination_config {
        destination_connection_profile = google_datastream_connection_profile.destination_connection_profile.id
        bigquery_destination_config {
            source_hierarchy_datasets {
                dataset_template {
                  location = var.dataset_region
                  dataset_id_prefix = var.dataset_id_prefix
                }
            }
        }
        
    }
    backfill_all {
        
        
    }

}

