resource "azurerm_mssql_server" "sqlserver" {
  name                          = var.sqlname
  #resource_group_name           = azurerm_resource_group.rg.name
  #location                      = azurerm_resource_group.rg.location
  resource_group_name = var.rgname
  location =var.rglocation
  version                       = "12.0"
  administrator_login           = var.administrator_login
  administrator_login_password  = var.administrator_login_password
  minimum_tls_version           = "1.2"
  public_network_access_enabled = var.ispublicenabled

}


