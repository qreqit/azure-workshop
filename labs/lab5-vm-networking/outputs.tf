output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "The name of the resource group."
}

output "core_vnet_name" {
  value       = azurerm_virtual_network.core_services.name
  description = "The name of the Core Services Virtual Network."
}

output "manufacturing_vnet_name" {
  value       = azurerm_virtual_network.manufacturing.name
  description = "The name of the Manufacturing Virtual Network."
}

output "core_vm_name" {
  value       = azurerm_windows_virtual_machine.core_services.name
  description = "The name of the Core Services Virtual Machine."
}

output "manufacturing_vm_name" {
  value       = azurerm_windows_virtual_machine.manufacturing.name
  description = "The name of the Manufacturing Virtual Machine."
}

output "vm_password" {
  value       = random_password.vm_password.result
  description = "The admin password for the virtual machines."
  sensitive   = true
}

output "route_table_name" {
  value       = azurerm_route_table.core_services.name
  description = "The name of the Core Services Route Table."
}
