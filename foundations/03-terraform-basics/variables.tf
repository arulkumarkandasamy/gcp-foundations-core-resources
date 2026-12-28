variable "region" {
  description = "Google Cloud region."
  type        = string
  default     = "europe-west3"
}

variable "labels" {
  description = "Change one of these in the demo, and look at the plan."
  type        = map(string)
  default = {
    project = "learning"
    session = "03"
  }
}
