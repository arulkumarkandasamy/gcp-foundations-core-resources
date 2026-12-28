variable "name" {
  description = "Name of the bucket. It must be unique among all Google Cloud customers."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.name)) && !startswith(var.name, "goog")
    error_message = "Use 3 to 63 lower-case letters, digits and hyphens. The first and the last must not be a hyphen, and the name must not start with goog."
  }
}

variable "location" {
  description = "Region of the bucket."
  type        = string
}

variable "versioning" {
  description = "Keep the old version when a file is overwritten or deleted."
  type        = bool
  default     = true
}

variable "labels" {
  description = "Labels of the bucket."
  type        = map(string)
  default     = {}
}
