resource "azurerm_resource_group" "main" {
  name     = "az104-rg7"
  location = var.location
}

resource "random_string" "sa_name" {
  length  = 16
  special = false
  upper   = false
}

resource "azurerm_storage_account" "main" {
  name                     = "storage${random_string.sa_name.result}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  network_rules {
    default_action             = "Deny"
    virtual_network_subnet_ids = [azurerm_subnet.main.id]

    ip_rules = [var.my_ip_address]
  }
}

resource "azurerm_storage_management_policy" "lifecycle" {
  storage_account_id = azurerm_storage_account.main.id

  rule {
    name    = "Movetocool"
    enabled = true
    filters {
      blob_types = ["blockBlob"]
    }
    actions {
      base_blob {
        tier_to_cool_after_days_since_modification_greater_than = 30
      }
    }
  }
}

resource "azurerm_storage_container" "data" {
  name                  = "data"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private"
}

resource "azurerm_storage_container_immutability_policy" "retention" {
  storage_container_resource_manager_id = azurerm_storage_container.data.id
  immutability_period_in_days           = 180

  depends_on = [azurerm_storage_blob.sample_file]
}

resource "azurerm_storage_blob" "sample_file" {
  name                   = "securitytest/sample.txt"
  storage_account_name   = azurerm_storage_account.main.name
  storage_container_name = azurerm_storage_container.data.name
  type                   = "Block"
  access_tier            = "Hot"
  source_content         = "Hello from Terraform! This simulates your uploaded file."
}

resource "azurerm_storage_share" "file_share" {
  name               = "share1"
  storage_account_id = azurerm_storage_account.main.id
  quota              = 50
}

resource "azurerm_virtual_network" "main" {
  name                = "vnet1"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.70.0.0/16"]
}

resource "azurerm_subnet" "main" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.70.0.0/24"]

  service_endpoints = ["Microsoft.Storage"]
}
