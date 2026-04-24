resource "azurerm_resource_group" "main" {
  name     = "az104-rg5"
  location = var.location
}

resource "random_password" "vm_password" {
  length           = 16
  special          = true
  override_special = "!@#$%&*"
}

resource "azurerm_virtual_network" "core_services" {
  name                = "CoreServicesVnet"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "core" {
  name                 = "Core"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.core_services.name
  address_prefixes     = ["10.0.0.0/24"]
}

resource "azurerm_network_interface" "core_services" {
  name                = "CoreServicesNIC"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "Internal"
    subnet_id                     = azurerm_subnet.core.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "core_services" {
  name                  = "CoreServicesVM"
  location              = azurerm_resource_group.main.location
  resource_group_name   = azurerm_resource_group.main.name
  size                  = "Standard_D2s_v3"
  admin_username        = "localadmin"
  admin_password        = random_password.vm_password.result
  network_interface_ids = [azurerm_network_interface.core_services.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2025-datacenter-g2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = null
  }
}

resource "azurerm_virtual_network" "manufacturing" {
  name                = "ManufacturingVnet"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  address_space       = ["172.16.0.0/16"]
}

resource "azurerm_subnet" "manufacturing" {
  name                 = "Manufacturing"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.manufacturing.name
  address_prefixes     = ["172.16.0.0/24"]
}

resource "azurerm_network_interface" "manufacturing" {
  name                = "ManufacturingNIC"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "Internal"
    subnet_id                     = azurerm_subnet.manufacturing.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "manufacturing" {
  name                  = "ManufacturingVM"
  location              = azurerm_resource_group.main.location
  resource_group_name   = azurerm_resource_group.main.name
  size                  = "Standard_D2s_v3"
  admin_username        = "localadmin"
  admin_password        = random_password.vm_password.result
  network_interface_ids = [azurerm_network_interface.manufacturing.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2025-datacenter-g2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = null
  }
}

resource "azurerm_virtual_network_peering" "mfg_to_core" {
  name                         = "ManufacturingVnet-to-CoreServicesVnet"
  resource_group_name          = azurerm_resource_group.main.name
  virtual_network_name         = azurerm_virtual_network.manufacturing.name
  remote_virtual_network_id    = azurerm_virtual_network.core_services.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

resource "azurerm_virtual_network_peering" "core_to_mfg" {
  name                         = "CoreServicesVnet-to-Manufacturing"
  resource_group_name          = azurerm_resource_group.main.name
  virtual_network_name         = azurerm_virtual_network.core_services.name
  remote_virtual_network_id    = azurerm_virtual_network.manufacturing.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

resource "azurerm_subnet" "perimeter" {
  name                 = "perimeter"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.core_services.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_route_table" "core_services" {
  name                = "rt-CoreServices"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
}

resource "azurerm_route" "perimeter" {
  name                   = "PerimetertoCore"
  resource_group_name    = azurerm_resource_group.main.name
  route_table_name       = azurerm_route_table.core_services.name
  address_prefix         = "10.0.0.0/16"
  next_hop_type          = "VirtualAppliance"
  next_hop_in_ip_address = "10.0.1.7"
}

resource "azurerm_subnet_route_table_association" "core_rt_assoc" {
  subnet_id      = azurerm_subnet.core.id
  route_table_id = azurerm_route_table.core_services.id
}
