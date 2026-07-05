terraform {
  backend "azurerm" {
    resource_group_name = "rg-azdevops"
    storage_account_name = "storageaz01"
    container_name = "container-01"
    key = "dev.terraform.tfstate"
  }
}