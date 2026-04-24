# Lab 04 - Implement Virtual Networking

This folder is a ready-to-run Terraform implementation for AZ-104 Lab 04.

## Personal data check

I checked this lab code for personal/sensitive values. No personal identifiers were found in the current `lab4` files.

Only generic lab values are used:

- resource group: `az104-rg4`
- region: `eastus` (default)
- virtual networks and subnets from the official lab
- generated DNS suffix (`contoso-xxxxxx.com`) to avoid public DNS name collisions

## Files included

- `main.tf` - creates VNets, subnets, ASG/NSG rules, and public/private DNS zones.
- `providers.tf` - Terraform and provider requirements.
- `variables.tf` - input variables.
- `outputs.tf` - useful outputs after apply.
- `terraform.tfvars.example` - sample variable values.

## Quick start

```bash
cd /home/greqit/azure-workshop/labs/lab4-networking
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

## Optional personal customization

If you want your own naming style, you can safely change:

- DNS base name in `main.tf` (`contoso` -> your preferred non-sensitive string)
- `location` in `terraform.tfvars`

Avoid adding personal emails, object IDs, or secrets directly into `.tf` files.

## Cleanup

```bash
az group delete --name az104-rg4 --yes --no-wait
```

