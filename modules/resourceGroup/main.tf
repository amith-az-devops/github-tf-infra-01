resource "azurerm_resource_group" "rg_az" {
  name = "rg-${var.baseName}-az"
  location = var.location
}