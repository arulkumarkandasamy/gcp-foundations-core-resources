output "budget" {
  description = "Name of the budget, to find it in Billing."
  value       = google_billing_budget.sandbox.display_name
}
