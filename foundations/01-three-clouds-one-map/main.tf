# Session 1, Google Cloud: read where we are, then put one free resource on the map.
# The project comes from the variable GOOGLE_PROJECT, so its id is in no file.

provider "google" {
  region = var.region
}

# A new project must allow a service before its first use.
resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

# --- Read: where am I? ---

data "google_project" "current" {}

data "google_compute_zones" "here" {
  region     = var.region
  depends_on = [google_project_service.compute]
}

# --- Create: an empty network. It costs nothing. ---

# No region here: in Google Cloud a network spans the whole world, and only its subnets have a region.
# Google Cloud networks take no labels, so the name has to say what it is for.
resource "google_compute_network" "map" {
  name                    = "vpc-learn-map"
  description             = "Session 1 of the learning series"
  auto_create_subnetworks = false
  depends_on              = [google_project_service.compute]
}
