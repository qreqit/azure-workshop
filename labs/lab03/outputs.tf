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
