# Session 4: Testing Terraform without a cloud

Session 4 of the [Google Cloud sessions](../../README.md).

**Creates:** nothing. The module of session 3 is tested with a stand-in (mock) provider.

**Cost:** free. No account and no sign-in.

## Run it

```bash
terraform init         # downloads the provider once
terraform validate
terraform test         # 5 passed, 0 failed
```

Do not run `terraform apply` here: this folder is a module, not a finished setup.

## Try it

In `main.tf`, change `public_access_prevention` to `"inherited"`. `terraform validate` still succeeds, but `terraform test` fails. Then change it back.

The tests are in [tests/private_bucket.tftest.hcl](tests/private_bucket.tftest.hcl).

## What this does not prove

A stand-in accepts almost anything. Whether the cloud accepts the name, the rights and the limits, you learn only from a real `plan` and `apply`.
