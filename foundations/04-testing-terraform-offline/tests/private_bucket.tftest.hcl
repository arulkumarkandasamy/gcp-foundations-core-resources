# Offline: the provider is a stand-in. No sign-in, no cost, nothing is created.
mock_provider "google" {
  mock_resource "google_storage_bucket" {
    defaults = { url = "gs://learn-test" }
  }
}

variables {
  name     = "learn-test"
  location = "europe-west3"
}

run "private_by_default" {
  assert {
    condition     = google_storage_bucket.this.public_access_prevention == "enforced"
    error_message = "Public access must be impossible."
  }

  assert {
    condition     = google_storage_bucket.this.uniform_bucket_level_access
    error_message = "Rights must be given on the bucket, not on single files."
  }
}

run "keeps_old_versions" {
  assert {
    condition     = google_storage_bucket.this.versioning[0].enabled
    error_message = "Versioning must be on unless somebody turns it off."
  }
}

run "versioning_can_be_turned_off" {
  variables {
    versioning = false
  }

  assert {
    condition     = google_storage_bucket.this.versioning[0].enabled == false
    error_message = "versioning = false must turn it off."
  }
}

run "address_comes_from_the_bucket" {
  assert {
    condition     = output.address == "gs://learn-test"
    error_message = "The address must be the one Google Cloud returns."
  }
}

# This run passes only when Terraform refuses the name.
run "names_that_google_keeps_for_itself_are_refused" {
  command = plan

  variables {
    name = "google-files"
  }

  expect_failures = [var.name]
}
