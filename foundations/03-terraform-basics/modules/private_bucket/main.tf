# A private place for files in Google Cloud: a Cloud Storage bucket. Google encrypts every bucket by itself.

resource "google_storage_bucket" "this" {
  name          = var.name
  location      = var.location
  storage_class = "STANDARD"

  public_access_prevention    = "enforced" # nobody can make the bucket or a file in it public
  uniform_bucket_level_access = true       # rights are given on the bucket, never on a single file

  versioning {
    enabled = var.versioning
  }

  labels = var.labels
}
