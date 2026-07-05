resource "azurerm_container_registry" "acr" {
  name                = "acr${var.baseName}az"
  resource_group_name = var.resourceGroup
  location            = var.location
  sku                 = "Premium"
  admin_enabled       = false
  georeplications {
    location                = "East US"
    zone_redundancy_enabled = false
    tags                    = {}
  }
  georeplications {
    location                = "North Europe"
    zone_redundancy_enabled = false
    tags                    = {}
  }
}