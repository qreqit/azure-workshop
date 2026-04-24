output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "The name of the resource group."
}

output "vm_admin_password" {
  value       = random_password.admin_password.result
  description = "The admin password for the virtual machines."
  sensitive   = true
}

output "lb_public_ip_address" {
  value       = azurerm_public_ip.lb.ip_address
  description = "The public IP address of the Load Balancer."
}

output "appgw_public_ip_address" {
  value       = azurerm_public_ip.appgw.ip_address
  description = "The public IP address of the Application Gateway."
}
