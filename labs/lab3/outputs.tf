output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "The name of the resource group."
}

output "primary_disk_id" {
  value       = azurerm_managed_disk.primary.id
  description = "The ID of the primary managed disk created directly by Terraform."
}

output "template_deployment_name" {
  value       = azurerm_resource_group_template_deployment.template_disk.name
  description = "The name of the ARM template deployment used for the second disk."
}

output "task2_template_file" {
  value       = "${path.module}/task2_template.json"
  description = "Template file for Task 2 (portal custom deployment)."
}

output "task3_template_file" {
  value       = "${path.module}/task3_template.json"
  description = "Template file for Task 3 (Cloud Shell PowerShell deployment)."
}

output "task4_template_file" {
  value       = "${path.module}/task4_template.json"
  description = "Template file for Task 4 (Cloud Shell CLI deployment)."
}