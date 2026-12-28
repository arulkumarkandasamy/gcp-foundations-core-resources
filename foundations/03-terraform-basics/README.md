# Session 3: Terraform, from the first line to a module

Session 3 of the [Google Cloud sessions](../../README.md).

**Creates:** a private Cloud Storage bucket, through the small module in [modules/private_bucket](modules/private_bucket/).

**Cost:** an empty bucket is free.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
terraform init
terraform plan      # read it before you go on
terraform apply
```

Then search for the name in the output `bucket_name` under Cloud Storage in the console.

## Try it

1. Change `session` in `labels` in `variables.tf` and run `terraform plan`. Terraform changes the resource in place; it does not replace it.
2. On the bucket's Protection tab, turn off object versioning by hand, and run `terraform plan` again. Terraform sees the difference and offers to put it back.
3. Open the output `bucket_address` without signing in. Access is refused.

## Clean up

```bash
terraform destroy
```

Google Cloud refuses to delete a bucket with files in it, old versions included. Empty it first.
