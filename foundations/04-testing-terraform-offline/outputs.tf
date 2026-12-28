output "name" {
  description = "Name of the bucket."
  value       = google_storage_bucket.this.name
}

output "address" {
  description = "Address of the bucket. It answers only to those who may read it."
  value       = google_storage_bucket.this.url
}
