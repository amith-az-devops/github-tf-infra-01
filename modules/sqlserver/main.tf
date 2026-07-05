resource "azurerm_mssql_server" "sql" {
  name                         = "sql-${var.baseName}-az"
  resource_group_name          = var.resourceGroup
  location                     = var.location
  version                      = "12.0"

  administrator_login          = "sqladmin"
  administrator_login_password = "P2ssw0rd1234"

  minimum_tls_version = "1.2"
}

resource "azurerm_mssql_database" "db" {
  name      = "db-${var.baseName}-az"
  server_id = azurerm_mssql_server.sql.id

  sku_name = "Basic"
}