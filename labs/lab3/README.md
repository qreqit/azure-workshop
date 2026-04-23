# Lab 03 - Manage Azure resources with ARM Templates

This folder is a ready-to-run implementation for AZ-104 Lab 03 tasks.

## What is included

- `main.tf` - creates `az104-rg3`, creates `az104-disk1`, and deploys `az104-disk2` using ARM template.
- `task2_template.json` + `parameters.json` - for Task 2 (portal custom template deployment).
- `parameters.tfdeploy.json` - lightweight parameters file used by Terraform ARM deployment resource.
- `task3_template.json` - for Task 3 (Cloud Shell PowerShell deployment; change disk name to `az104-disk3`).
- `task4_template.json` - for Task 4 (Cloud Shell CLI deployment; change disk name to `az104-disk4`).
- `azuredeploydisk.bicep` - for Task 5 (Bicep deployment; default disk name `az104-disk5`).

## Personal data safety note

If you copied files from someone else, verify and replace any personal/sensitive values before deployment:

- subscription IDs
- tenant IDs
- email/object IDs
- storage account names

This lab folder currently uses only generic lab values and no personal IDs.

## Terraform quick start (Task 1 + part of Task 2)

```bash
cd /home/greqit/azure-workshop/labs/lab3
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

Expected after apply:

- resource group `az104-rg3`
- managed disk `az104-disk1`
- managed disk `az104-disk2` (from ARM template deployment)

## Cloud Shell commands

### Task 3 (PowerShell)

```powershell
New-AzResourceGroupDeployment -ResourceGroupName az104-rg3 -TemplateFile task3_template.json -TemplateParameterFile parameters.json
Get-AzDisk | ft Name,ResourceGroupName,Location,DiskSizeGb,ProvisioningState
```

Before running, in `task3_template.json` set `disk_name` default to `az104-disk3`.

### Task 4 (CLI)

```bash
az deployment group create --resource-group az104-rg3 --template-file task4_template.json --parameters parameters.json
az disk list --resource-group az104-rg3 --output table
```

Before running, in `task4_template.json` set `disk_name` default to `az104-disk4`.

### Task 5 (Bicep)

```bash
az deployment group create --resource-group az104-rg3 --template-file azuredeploydisk.bicep
az disk list --resource-group az104-rg3 --output table
```

Defaults already match lab: `az104-disk5`, `diskSizeInGiB=32`, `StandardSSD_LRS`.

## Cleanup

```bash
az group delete --name az104-rg3 --yes --no-wait
```
