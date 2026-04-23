data "azurerm_subscription" "current" {}

locals {
  use_require_policy = var.policy_phase == "require"
  use_inherit_policy = var.policy_phase == "inherit"
}

resource "azurerm_resource_group" "governance" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    "${var.required_tag_name}" = var.required_tag_value
  }
}

resource "azurerm_management_lock" "rg_cannot_delete" {
  name       = var.lock_name
  scope      = azurerm_resource_group.governance.id
  lock_level = "CanNotDelete"
  notes      = "Protects governance lab resource group from accidental deletion."
}

data "azurerm_policy_definition" "require_tag_and_value" {
  display_name = "Require a tag and its value on resources"
}

data "azurerm_policy_definition" "inherit_tag_if_missing" {
  display_name = "Inherit a tag from the resource group if missing"
}

resource "azurerm_resource_group_policy_assignment" "require_tag_and_value" {
  count                = local.use_require_policy ? 1 : 0
  name                 = "require-cost-center-tag-and-value"
  resource_group_id    = azurerm_resource_group.governance.id
  policy_definition_id = data.azurerm_policy_definition.require_tag_and_value.id
  display_name         = "Require Cost Center tag and its value on resources"
  description          = "Require Cost Center tag and value 000 on all resources in the resource group"

  parameters = jsonencode({
    tagName = {
      value = var.required_tag_name
    }
    tagValue = {
      value = var.required_tag_value
    }
  })
}

resource "azurerm_resource_group_policy_assignment" "inherit_tag_if_missing" {
  count                = local.use_inherit_policy ? 1 : 0
  name                 = "inherit-cost-center-tag-if-missing"
  resource_group_id    = azurerm_resource_group.governance.id
  policy_definition_id = data.azurerm_policy_definition.inherit_tag_if_missing.id
  display_name         = "Inherit the Cost Center tag and its value 000 from the resource group if missing"
  description          = "Inherit the Cost Center tag and its value 000 from the resource group if missing"
  location             = var.location

  identity {
    type = "SystemAssigned"
  }

  parameters = jsonencode({
    tagName = {
      value = var.required_tag_name
    }
  })
}

resource "azurerm_resource_group_policy_remediation" "inherit_tag_remediation" {
  count                = local.use_inherit_policy ? 1 : 0
  name                 = "inherit-cost-center-remediation"
  resource_group_id    = azurerm_resource_group.governance.id
  policy_assignment_id = azurerm_resource_group_policy_assignment.inherit_tag_if_missing[0].id
}
