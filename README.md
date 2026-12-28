# Google Cloud: foundations and core resources

The Terraform code of a YouTube series that teaches Azure, AWS and Google Cloud side by side. This repository holds the Google Cloud part. Each session has a folder of its own that works without the others.

## Foundations

| Session | Topic | What the code creates |
| --- | --- | --- |
| 1 | [Three clouds, one map](foundations/01-three-clouds-one-map/) | An empty network |
| 2 | [Budgets and a safe sandbox](foundations/02-budgets-and-safe-sandbox/) | A monthly budget with email alerts |
| 3 | [Terraform, from the first line to a module](foundations/03-terraform-basics/) | A private bucket |
| 4 | [Testing Terraform without a cloud](foundations/04-testing-terraform-offline/) | Nothing |

The sessions on core resources (identity, networks, servers, storage, databases) follow in this repository.

The same sessions for the other clouds: [AWS](https://github.com/arulkumarkandasamy/aws-foundations-core-resources) and [Azure](https://github.com/arulkumarkandasamy/azure-foundations-core-resources).

## What you need

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.11 or newer
- [Google Cloud CLI](https://cloud.google.com/sdk/docs/install)
- A Google Cloud project used only for learning, with billing switched on. The role Owner on that project is enough for sessions 1 and 3. Session 2 also needs Billing Account Costs Manager on the billing account.

Session 4 needs only Terraform: no account and no sign-in.

## Sign in

The commands are for Bash (Linux, macOS, or WSL on Windows). You sign in through the browser. Do not create access keys or key files for these sessions.

```bash
export GOOGLE_PROJECT="your-project-id"
gcloud auth login --update-adc         # signs in gcloud and Terraform
gcloud auth application-default set-quota-project "$GOOGLE_PROJECT"

# the first time only: the services that Terraform itself needs
gcloud services enable serviceusage.googleapis.com cloudresourcemanager.googleapis.com cloudbilling.googleapis.com --project "$GOOGLE_PROJECT"
```

## Run a session

```bash
cd foundations/01-three-clouds-one-map
terraform init
terraform plan       # read it before you go on
terraform apply
terraform destroy    # when you are done
```

Start with session 2 if you want the budget alerts on before you create anything else. The alerts send emails; they do not stop spending.

Sign out when you are done:

```bash
gcloud auth application-default revoke
gcloud auth revoke
```

## Keep your own data out of Git

Terraform writes what it created to `terraform.tfstate`. That file can hold account ids and your email address. The `.gitignore` here leaves out state files, plan files and `.tfvars` files; keep it that way in your fork. Do not delete a state file while its resources exist, because `terraform destroy` needs it.

## Licence

[MIT](LICENSE): you may use, change and share this code.
