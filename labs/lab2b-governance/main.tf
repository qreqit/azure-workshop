resource "azurerm_resource_group" "main" {
  name     = "az104-rg2"
  location = var.location

  tags = {
    "Cost Center" = "000"
  }
}

data "azurerm_policy_definition_built_in" "require_tag" {
  display_name = "Require a tag and its value on resource groups"
}

resource "azurerm_resource_group_policy_assignment" "require_cost_center" {
  name                 = "Require Cost Center tag and its value on resources"
  description          = "Require Cost Center tag and its value on all resources in the resource group"
  enforce              = true
  policy_definition_id = data.azurerm_policy_definition_built_in.require_tag.id
  resource_group_id    = azurerm_resource_group.main.id

  parameters = jsonencode({
    tagName = {
      value = "Cost Center"
    }
    tagValue = {
      value = "000"
    }
  })
}

data "azurerm_policy_definition_built_in" "inherit_tag" {
  display_name = "Inherit a tag from the resource group if missing"
}

resource "azurerm_resource_group_policy_assignment" "inherit_cost_center" {
  name                 = "Inherit the Cost Center tag and its value on resources"
  description          = "Inherit the Cost Center tag and its value from the resource group if missing"
  enforce              = true
  policy_definition_id = data.azurerm_policy_definition_built_in.inherit_tag.id
  resource_group_id    = azurerm_resource_group.main.id
  location             = azurerm_resource_group.main.location

  identity {
    type = "SystemAssigned"
  }

  parameters = jsonencode({
    tagName = {
      value = "Cost Center"
    }
  })
}

resource "azurerm_resource_group_policy_remediation" "inherit_cost_center" {
  name                 = "remediate-cost-center-tags"
  policy_assignment_id = azurerm_resource_group_policy_assignment.inherit_cost_center.id
  resource_group_id    = azurerm_resource_group.main.id
}

resource "azurerm_management_lock" "main" {
  name       = "rg-lock"
  scope      = azurerm_resource_group.main.id
  lock_level = "CanNotDelete"
  notes      = "Prevent accidental deletion of the resource group"
}
