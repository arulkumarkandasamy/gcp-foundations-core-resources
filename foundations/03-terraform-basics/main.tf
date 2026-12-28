# Session 3, Google Cloud: provider, resource, module. The project comes from the variable GOOGLE_PROJECT.

provider "google" {
  region = var.region
}

# Bucket names are unique in the whole world. Six random characters make a clash unlikely.
resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

module "bucket" {
  source = "./modules/private_bucket"

  name     = "learn-terraform-${random_string.suffix.result}"
  location = var.region
  labels   = var.labels
}
