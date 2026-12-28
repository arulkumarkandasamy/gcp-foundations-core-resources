# Session 2, Google Cloud: a budget that warns before the bill does.
# The project comes from the variable GOOGLE_PROJECT. In Google Cloud the project itself is the sandbox.

provider "google" {
  # A budget belongs to the billing account, not to a project. Google still wants to know which project makes
  # the call: that is the variable GOOGLE_BILLING_PROJECT. Give it the same value as GOOGLE_PROJECT.
  user_project_override = true
}

data "google_project" "sandbox" {}

resource "google_project_service" "needed" {
  for_each           = toset(["billingbudgets.googleapis.com", "monitoring.googleapis.com"])
  service            = each.key
  disable_on_destroy = false
}

# In Azure and AWS the address is part of the budget. Here it is a resource of its own.
resource "google_monitoring_notification_channel" "email" {
  display_name = "Budget alerts"
  type         = "email"
  labels       = { email_address = var.alert_email }
  depends_on   = [google_project_service.needed]
}

resource "google_billing_budget" "sandbox" {
  billing_account = data.google_project.sandbox.billing_account
  display_name    = "learning-sandbox"

  # A billing account can pay for many projects. Count only this one.
  budget_filter {
    projects               = ["projects/${data.google_project.sandbox.number}"]
    credit_types_treatment = "EXCLUDE_ALL_CREDITS" # credits would hide what we use
  }

  amount {
    specified_amount {
      units = tostring(var.monthly_budget)
    }
  }

  # Money already spent: a first warning, then the limit. Here 1.0 means 100 percent.
  threshold_rules {
    threshold_percent = 0.5
  }

  threshold_rules {
    threshold_percent = 1.0
  }

  # Money that will be spent if the month goes on like this. This is the useful one: it comes early.
  threshold_rules {
    threshold_percent = 1.0
    spend_basis       = "FORECASTED_SPEND"
  }

  all_updates_rule {
    monitoring_notification_channels = [google_monitoring_notification_channel.email.id]
  }

  depends_on = [google_project_service.needed]
}
