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

output "web_asg_id" {
  value       = azurerm_application_security_group.web.id
  description = "The ID of the Web Application Security Group."
}

output "secure_nsg_id" {
  value       = azurerm_network_security_group.secure.id
  description = "The ID of the Secure Network Security Group."
}

output "public_dns_zone_name" {
  value       = azurerm_dns_zone.public_dns.name
  description = "The name of the public DNS zone."
}

output "private_dns_zone_name" {
  value       = azurerm_private_dns_zone.private_dns.name
  description = "The name of the private DNS zone."
}