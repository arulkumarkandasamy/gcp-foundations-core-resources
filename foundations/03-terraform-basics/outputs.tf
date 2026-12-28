output "bucket_name" {
  description = "Search for this name in the console."
  value       = module.bucket.name
}

output "bucket_address" {
  description = "Open it without signing in: access is refused."
  value       = module.bucket.address
}
