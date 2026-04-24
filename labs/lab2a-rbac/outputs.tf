output "management_group_id" {
  value       = azurerm_management_group.main.id
  description = "The ID of the created management group."
}

output "helpdesk_group_id" {
  value       = azuread_group.helpdesk.object_id
  description = "The Object ID of the Help Desk group."
}

output "custom_role_id" {
  value       = azurerm_role_definition.custom_support.role_definition_id
  description = "The ID of the custom RBAC role definition."
}
