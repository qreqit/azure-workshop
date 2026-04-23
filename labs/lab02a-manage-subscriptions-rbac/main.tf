resource "azurerm_management_group" "main" {
  name         = var.management_group_id
  display_name = var.management_group_display_name
}

resource "azuread_group" "helpdesk" {
  display_name     = var.helpdesk_group_name
  security_enabled = true
}

data "azurerm_role_definition" "vm_contributor" {
  name = "Virtual Machine Contributor"
}

resource "azurerm_role_assignment" "helpdesk_vm_contrib" {
  scope              = azurerm_management_group.main.id
  role_definition_id = data.azurerm_role_definition.vm_contributor.id
  principal_id       = azuread_group.helpdesk.object_id
}

data "azurerm_role_definition" "support_contributor" {
  name = "Support Request Contributor"
}

resource "azurerm_role_definition" "custom_support" {
  name        = "Custom Support Request"
  scope       = azurerm_management_group.main.id
  description = "A custom contributor role for support requests."

  permissions {
    actions      = data.azurerm_role_definition.support_contributor.permissions[0].actions
    data_actions = data.azurerm_role_definition.support_contributor.permissions[0].data_actions

    not_actions = [
      "Microsoft.Support/register/action"
    ]
  }

  assignable_scopes = [
    azurerm_management_group.main.id
  ]
}
