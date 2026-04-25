output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "The name of the resource group."
}

output "vm_id" {
  value       = azurerm_windows_virtual_machine.main.id
  description = "The ID of the virtual machine."
}

output "vm_password" {
  value       = random_password.vm_password.result
  description = "The admin password for the virtual machine."
  sensitive   = true
}

output "log_analytics_workspace_id" {
  value       = azurerm_log_analytics_workspace.main.id
  description = "The ID of the Log Analytics Workspace."
}
