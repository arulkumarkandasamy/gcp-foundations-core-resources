output "where_am_i" {
  description = "The place in Google Cloud in which this configuration works."
  value = {
    account = data.google_project.current.name
    region  = var.region
    zones   = data.google_compute_zones.here.names
    network = google_compute_network.map.name
    scope   = "all regions"
  }
}
