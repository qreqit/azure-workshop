resource "azurerm_resource_group" "region1" {
  name     = "az104-rg-region1"
  location = var.location
}

resource "azurerm_resource_group" "region2" {
  name     = "az104-rg-region2"
  location = var.secondary_location
}

resource "random_password" "vm_password" {
  length           = 16
  special          = true
  override_special = "!@#$"
}

resource "random_string" "sa_name" {
  length  = 16
  special = false
  upper   = false
}

resource "azurerm_virtual_network" "main" {
  name                = "az104-10-vnet"
  resource_group_name = azurerm_resource_group.region1.name
  location            = azurerm_resource_group.region1.location
  address_space       = ["10.10.0.0/16"]
}

resource "azurerm_subnet" "main" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.region1.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.10.0.0/24"]
}

resource "azurerm_network_interface" "main" {
  name                = "az104-10-nic"
  resource_group_name = azurerm_resource_group.region1.name
  location            = azurerm_resource_group.region1.location

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "main" {
  name                  = "az104-10-vm0"
  resource_group_name   = azurerm_resource_group.region1.name
  location              = azurerm_resource_group.region1.location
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

resource "azurerm_recovery_services_vault" "region1" {
  name                = "az104-rsv-region1"
  resource_group_name = azurerm_resource_group.region1.name
  location            = azurerm_resource_group.region1.location
  sku                 = "Standard"

  storage_mode_type   = "GeoRedundant"
  soft_delete_enabled = true
}

resource "azurerm_backup_policy_vm" "daily" {
  name                = "az104-backup"
  resource_group_name = azurerm_resource_group.region1.name
  recovery_vault_name = azurerm_recovery_services_vault.region1.name

  policy_type = "V1"
  timezone    = "UTC"

  backup {
    frequency = "Daily"
    time      = "00:00"
  }

  retention_daily {
    count = 30
  }

  instant_restore_retention_days = 2
}

resource "azurerm_backup_protected_vm" "main" {
  resource_group_name = azurerm_resource_group.region1.name
  recovery_vault_name = azurerm_recovery_services_vault.region1.name
  source_vm_id        = azurerm_windows_virtual_machine.main.id
  backup_policy_id    = azurerm_backup_policy_vm.daily.id
}

resource "azurerm_storage_account" "diagnostics" {
  name                     = "diag${random_string.sa_name.result}"
  resource_group_name      = azurerm_resource_group.region1.name
  location                 = azurerm_resource_group.region1.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_monitor_diagnostic_setting" "rsv_diagnostics" {
  name               = "Logs and Metrics to storage"
  target_resource_id = azurerm_recovery_services_vault.region1.id
  storage_account_id = azurerm_storage_account.diagnostics.id

  enabled_log {
    category = "AzureBackupReport"
  }

  enabled_log {
    category = "AddonAzureBackupJobs"
  }

  enabled_log {
    category = "AddonAzureBackupAlerts"
  }

  enabled_log {
    category = "AzureSiteRecoveryJobs"
  }

  enabled_log {
    category = "AzureSiteRecoveryEvents"
  }
}

resource "azurerm_recovery_services_vault" "region2" {
  name                = "az104-rsv-region2"
  resource_group_name = azurerm_resource_group.region2.name
  location            = azurerm_resource_group.region2.location
  sku                 = "Standard"
}
