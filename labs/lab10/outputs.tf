output "resource_group_region1_name" {
  value       = azurerm_resource_group.region1.name
  description = "The name of the resource group in region 1."
}

output "resource_group_region2_name" {
  value       = azurerm_resource_group.region2.name
  description = "The name of the resource group in region 2."
}

output "primary_vm_id" {
  value       = azurerm_windows_virtual_machine.main.id
  description = "The ID of the primary virtual machine."
}

output "vm_password" {
  value       = random_password.vm_password.result
  description = "The admin password for the virtual machine."
  sensitive   = true
}
