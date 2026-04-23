resource "azurerm_resource_group" "main" {
  name     = "az104-rg3"
  location = var.location
}

resource "azurerm_managed_disk" "primary" {
  name                 = "az104-disk1"
  resource_group_name  = azurerm_resource_group.main.name
  location             = azurerm_resource_group.main.location
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 32
}

resource "azurerm_resource_group_template_deployment" "template_disk" {
  name                = "az104-disk2"
  resource_group_name = azurerm_resource_group.main.name
  deployment_mode     = "Incremental"
  template_content    = file("${path.module}/task2_template.json")
  parameters_content  = file("${path.module}/parameters.tfdeploy.json")

  # Avoid drift noise because ARM deployment resource returns normalized JSON.
  lifecycle {
    ignore_changes = [
      template_content,
      parameters_content
    ]
  }
}