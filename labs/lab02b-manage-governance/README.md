# Lab 02b - Manage Governance via Azure Policy

Terraform implementation aligned to AZ-104 Lab 02b tasks:

- Creates resource group `az104-rg2` in `eastus`.
- Sets tag `Cost Center=000` on the resource group.
- Supports Task 2 built-in policy: `Require a tag and its value on resources`.
- Supports Task 3 built-in policy: `Inherit a tag from the resource group if missing` plus remediation.
- Applies `CanNotDelete` lock (`rg-lock`) to test delete protection.

## Prerequisites

- Azure CLI logged in (`az login`).
- Correct subscription selected (`az account set --subscription "<SUBSCRIPTION_ID>"`).
- Terraform 1.5+.

## Files

- `providers.tf` - Terraform/provider config.
- `variables.tf` - Inputs.
- `main.tf` - Resources and built-in policy assignments.
- `outputs.tf` - Useful IDs.
- `terraform.tfvars.example` - Example values.

## Quick start

1. Go to the lab folder:

   `cd /home/greqit/azure-workshop/labs/lab02b-manage-governance`

2. Create local variables file:

   `cp terraform.tfvars.example terraform.tfvars`

3. Task 2 mode (enforce `Require a tag and its value on resources`):

   - Set `policy_phase = "require"` in `terraform.tfvars`
   - `terraform init`
   - `terraform apply`
   - Try creating a storage account in `az104-rg2` without tag `Cost Center=000` (should be denied)

4. Task 3 mode (replace assignment with `Inherit a tag from the resource group if missing`):

   - Set `policy_phase = "inherit"` in `terraform.tfvars`
   - `terraform apply`
   - Create a storage account without tag (should inherit `Cost Center=000`)

5. Task 4 lock validation:

   - Try deleting resource group `az104-rg2` in portal (should be blocked by `rg-lock`)

## Notes

- `policy_phase` lets you move between Task 2 and Task 3 without manual assignment deletion.
- `inherit` is the final state expected after Task 3.

## Verify in Azure Portal

- `Resource groups` -> `az104-rg2` -> `Tags`: verify `Cost Center=000`.
- `Policy` -> `Assignments`: verify assignment for current `policy_phase`.
- `Resource groups` -> `az104-rg2` -> `Locks`: verify `rg-lock` with `CanNotDelete`.

## Cleanup

- `terraform destroy`

If lock prevents deletion sequence, Terraform handles ordering automatically by deleting lock first.
