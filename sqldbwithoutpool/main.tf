resource "azurerm_mssql_database" "sqldb_1" {
  name= var.db1_name
  server_id = var.server_id

}
