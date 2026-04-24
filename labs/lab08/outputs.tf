output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "The name of the resource group."
}

output "vm_admin_password" {
  value       = random_password.admin_password.result
  description = "The admin password for the virtual machines and scale set."
  sensitive   = true
}

output "vmss_name" {
  value       = azurerm_windows_virtual_machine_scale_set.main.name
  description = "The name of the Virtual Machine Scale Set."
}

output "vmss_public_ip" {
  value       = azurerm_public_ip.vmss.ip_address
  description = "The public IP address of the VMSS Load Balancer."
}
