# Lab 02a - Manage Subscriptions and RBAC

Terraform implementation for AZ-104 Lab 02a:

- Creates management group `az104-mg1` (or custom value).
- Creates Entra ID security group `Help Desk`.
- Assigns built-in role `Virtual Machine Contributor` to Help Desk at management group scope.
- Creates custom role `Custom Support Request` cloned from `Support Request Contributor` with excluded action `Microsoft.Support/register/action`.

## Prerequisites

- Azure subscription with permission to manage management groups and RBAC.
- Tenant-level access for management groups.
- Terraform 1.5+.
- Azure CLI logged in: `az login`.

## Files

- `providers.tf` - Terraform and provider configuration.
- `variables.tf` - Input variables.
- `main.tf` - Core resources.
- `outputs.tf` - Result IDs.
- `terraform.tfvars.example` - Example variable values.

## Quick start

1. Create your local variables file:

   `cp terraform.tfvars.example terraform.tfvars`

2. Sign in to Azure CLI and pick your target subscription:

   - `az login`
   - `az account set --subscription "<YOUR_SUBSCRIPTION_ID>"`

3. Run Terraform:

   - `terraform init`
   - `terraform plan`
   - `terraform apply`

4. Validate in Azure portal:

   - Open Management groups and find `az104-mg1`.
   - Open Access control (IAM) and verify Help Desk has `Virtual Machine Contributor`.
   - Open Role definitions and verify `Custom Support Request` exists.
   - Open Activity log on the management group and filter role assignment operations.

## Cleanup

- `terraform destroy`

Or use Azure CLI:

- `az account management-group delete --name az104-mg1`
