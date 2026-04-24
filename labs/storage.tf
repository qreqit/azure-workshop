resource "azurerm_storage_account" "backend" {
  name                     = "projectworkshopterraform"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  blob_properties {
    versioning_enabled = true
  }
}

resource "azurerm_storage_container" "backend" {
  name                  = "terraform-backend"
  storage_account_id    = azurerm_storage_account.backend.id
  container_access_type = "private"
}
