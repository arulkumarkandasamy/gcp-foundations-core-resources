# Session 1: Three clouds, one map

Session 1 of the [Google Cloud sessions](../../README.md).

**Creates:** an empty VPC network, `vpc-learn-map`. The output `where_am_i` shows the account, the region and its zones.

**Cost:** free.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
terraform init
terraform plan      # read it before you go on
terraform apply
```

## Look for

- A Google Cloud network spans all regions. Only its subnets have a region.
- The first run switches on the Compute Engine API, which can take a few minutes. `terraform destroy` leaves it on, which is free.

## Clean up

```bash
terraform destroy
```
