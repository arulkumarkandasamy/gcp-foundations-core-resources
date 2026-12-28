# Session 2: Budgets and a safe sandbox

Session 2 of the [Google Cloud sessions](../../README.md).

**Creates:** a budget of 10 a month, in the currency of your billing account, with three alerts, and the email address they go to.

**Cost:** free. Budgets that only send emails cost nothing.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
export TF_VAR_alert_email="you@example.com"   # your address; it stays out of the code
export GOOGLE_BILLING_PROJECT="$GOOGLE_PROJECT"
terraform init
terraform plan      # read it before you go on
terraform apply
```

For another amount, add `-var monthly_budget=20` to `plan` and `apply`.

## Look for

- The three alerts: half of the budget spent, all of it spent, and all of it expected to be spent by the end of the month. The last one comes early enough to act on.
- The plan shows `(sensitive value)` in place of your address. The state file still holds it.
- A budget belongs to the billing account, not to a project. The filter in the code makes it count only your learning project.
- A budget warns. It does not stop spending.

## Clean up

Leave this one on while you follow the series, and keep the folder with its state file. At the very end:

```bash
terraform destroy
```
