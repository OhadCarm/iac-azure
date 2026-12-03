# terraform

A storage account deployed with **Terraform** (`main.tf`, azurerm provider) — to contrast Terraform's flow with ARM/Bicep.

## How the Terraform flow differs from ARM/Bicep

| | ARM / Bicep | Terraform |
|---|---|---|
| How resources are created | submit a template to the `Microsoft.Resources/deployments` API; Azure orchestrates | the azurerm provider calls each resource's REST API **directly** (PUT/PATCH/DELETE) |
| Azure **Deployments** blade | shows a deployment record (and nested ones) | **nothing** — Terraform doesn't create deployments |
| Source of truth | Azure's deployment history + live state | Terraform's own **state file** (`terraform.tfstate`) |
| "Export template" | per-deployment export exists | no per-deployment export; the **RG-level** export still reconstructs an ARM template from live state (Azure reverse-engineering, not a Terraform artifact) |

> Exception: the `azurerm_resource_group_template_deployment` resource (or AzAPI) *does* create an ARM deployment, because it literally submits an ARM template. Normal `azurerm_*` resources do not.

## Run it

```
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)   # azurerm 4.x needs this
terraform -chdir=terraform init     # downloads providers, writes .terraform.lock.hcl
terraform -chdir=terraform plan     # preview (like what-if)
terraform -chdir=terraform apply    # create the resources
terraform -chdir=terraform destroy  # tear down when done
```

Auth uses your `az login` session automatically.

## Files Terraform generates (git-ignored)

- `.terraform/` — downloaded provider plugins
- `terraform.tfstate` / `*.tfstate.*` — **state (can contain secrets) — never commit**
- `.terraform.lock.hcl` — provider lock file — **is** committed (pins provider versions)
