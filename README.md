add

## Pre-deployment checks

Run `terraform fmt -check -recursive` from the Terraform directory. In the intended environment directory, run `terraform init -backend=false` and `terraform validate` for local configuration checks. Before planning against Azure, confirm the subscription, backend and environment. Review the plan before applying; never commit credentials or state files.
