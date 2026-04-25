resource "azurerm_resource_group" "main" {
  name     = "az104-rg11"
  location = var.location
}

resource "random_password" "vm_password" {
  length           = 16
  special          = true
  override_special = "!@#$"
}

resource "azurerm_virtual_network" "main" {
  name                = "az104-11-vnet"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  address_space       = ["10.11.0.0/16"]
}

resource "azurerm_subnet" "main" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.11.0.0/24"]
}

resource "azurerm_network_interface" "main" {
  name                = "az104-11-nic"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "main" {
  name                  = "az104-vm0"
  resource_group_name   = azurerm_resource_group.main.name
  location              = azurerm_resource_group.main.location
  size                  = "Standard_D2s_v3"
  admin_username        = "localadmin"
  admin_password        = random_password.vm_password.result
  network_interface_ids = [azurerm_network_interface.main.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2025-datacenter-g2"
    version   = "latest"
  }
}

resource "azurerm_log_analytics_workspace" "main" {
  name                = "az104-11-law"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_log_analytics_solution" "vm_insights" {
  solution_name         = "VMInsights"
  location              = azurerm_resource_group.main.location
  resource_group_name   = azurerm_resource_group.main.name
  workspace_resource_id = azurerm_log_analytics_workspace.main.id
  workspace_name        = azurerm_log_analytics_workspace.main.name

  plan {
    publisher = "Microsoft"
    product   = "OMSGallery/VMInsights"
  }
}

resource "azurerm_virtual_machine_extension" "ama" {
  name                       = "AzureMonitorWindowsAgent"
  virtual_machine_id         = azurerm_windows_virtual_machine.main.id
  publisher                  = "Microsoft.Azure.Monitor"
  type                       = "AzureMonitorWindowsAgent"
  type_handler_version       = "1.0"
  auto_upgrade_minor_version = true
}

resource "azurerm_virtual_machine_extension" "da" {
  name                       = "DependencyAgentWindows"
  virtual_machine_id         = azurerm_windows_virtual_machine.main.id
  publisher                  = "Microsoft.Azure.Monitoring.DependencyAgent"
  type                       = "DependencyAgentWindows"
  type_handler_version       = "9.10"
  auto_upgrade_minor_version = true
}

resource "azurerm_monitor_data_collection_rule" "dcr" {
  name                = "MSVMI-az104-11-dcr"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  destinations {
    log_analytics {
      workspace_resource_id = azurerm_log_analytics_workspace.main.id
      name                  = "law-destination"
    }
  }

  data_flow {
    destinations = ["law-destination"]
    streams = [
      "Microsoft-InsightsMetrics",
      "Microsoft-ServiceMap"
    ]
  }

  data_sources {
    extension {
      name           = "DependencyAgentDataSource"
      extension_name = "DependencyAgent"

      streams = [
        "Microsoft-InsightsMetrics",
        "Microsoft-ServiceMap"
      ]

      extension_json = jsonencode(
        {
          "enableCollection" : true
        }
      )
    }
  }
}

resource "azurerm_monitor_data_collection_rule_association" "dcra" {
  name                    = "vm-dcra"
  target_resource_id      = azurerm_windows_virtual_machine.main.id
  data_collection_rule_id = azurerm_monitor_data_collection_rule.dcr.id
}

resource "azurerm_monitor_action_group" "ops_team" {
  name                = "Alert the operations team"
  resource_group_name = azurerm_resource_group.main.name
  short_name          = "AlertOpsTeam"

  email_receiver {
    name                    = "VM was deleted"
    email_address           = var.ops_email_address
    use_common_alert_schema = true
  }
}

resource "azurerm_monitor_activity_log_alert" "vm_delete" {
  name                = "VM was deleted"
  resource_group_name = azurerm_resource_group.main.name
  location            = "global"
  scopes              = [azurerm_resource_group.main.id]
  description         = "A VM in your resource group was deleted"

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.Compute/virtualMachines/delete"
  }

  action {
    action_group_id = azurerm_monitor_action_group.ops_team.id
  }
}

resource "azurerm_monitor_alert_processing_rule_suppression" "maintenance" {
  name                = "planned-maintenance"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_resource_group.main.id]
  description         = "Suppress notifications during planned maintenance."

  schedule {
    effective_from  = "2026-03-14T22:00:00"
    effective_until = "2026-03-15T07:00:00"
    time_zone       = "Eastern Standard Time"
  }
}
